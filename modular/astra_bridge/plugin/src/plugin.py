import json
import os
from pathlib import Path
import re
from tempfile import NamedTemporaryFile
from typing import Literal

from astra_plugin_sdk import Plugin, tool


class BandaTrooperBridge(Plugin):
    async def mailbox(self):
        config = json.loads(await self.host.get_config()) if self.host else self.config
        folder = Path(config.get("mailbox", ""))
        if not folder.is_absolute() or not folder.is_dir():
            raise ValueError("Укажи существующую локальную папку data/astra_bridge.")
        return folder

    def read_state(self, folder):
        return json.loads((folder / "state.json").read_text(encoding="utf-8"))

    async def send_action(self, action):
        temporary = None
        try:
            folder = await self.mailbox()
            state = self.read_state(folder)
            is_stop = action == "stop"
            token = state.get("consent" if is_stop else "lease")
            if not isinstance(token, str) or not re.fullmatch(r"\{[0-9a-fA-F-]{1,48}\}(?:-[0-9]+)?", token):
                return "Ева ещё не разрешила управление в игре."
            filename = "stop.txt" if is_stop else "command.txt"
            payload = token if is_stop else f"{token} {action}"
            with NamedTemporaryFile(dir=folder, prefix=".astra-", delete=False) as pending:
                temporary = Path(pending.name)
                pending.write(payload.encode("ascii"))
            os.link(temporary, folder / filename)
            return "Команда передана серверу. Проверь результат отдельным запросом состояния."
        except FileExistsError:
            return "Сервер ещё обрабатывает предыдущую команду."
        except (OSError, ValueError):
            return "Папка моста или состояние игры сейчас недоступны."
        finally:
            if temporary is not None:
                try:
                    temporary.unlink(missing_ok=True)
                except OSError:
                    pass

    @tool("Получить состояние Евы в BandaTroopers. Перед шагом проверяй, разрешила ли Ева управление.")
    async def get_eva_state(self) -> dict:
        try:
            state = self.read_state(await self.mailbox())
            state.pop("lease", None)
            state.pop("consent", None)
            return state
        except (OSError, ValueError):
            return {"status": "unavailable"}

    @tool("Сделать один шаг за Еву через обычное движение Rifleman в BandaTroopers.")
    async def step_eva(self, direction: Literal["north", "south", "east", "west"]) -> str:
        if direction not in ("north", "south", "east", "west"):
            return "Неизвестное направление."
        return await self.send_action(direction)

    @tool("По просьбе «стоп» отозвать игровое управление Евой до нового разрешения в BYOND.")
    async def stop_eva(self) -> str:
        return await self.send_action("stop")


if __name__ == "__main__":
    BandaTrooperBridge().run()
