import { useBackend } from '../backend';
import { Box, Button, NoticeBox, ProgressBar, Section } from '../components';
import { Window } from '../layouts';

export const GMLaptop = () => {
  const { data, act } = useBackend();
  return (
    <Window width={550} height={500} theme="ntos">
      <Window.Content scrollable>
        <Section
          title={data.title}
          buttons={data.admin && (
            <Button icon="pen" disabled={!!data.transfer} onClick={() => act('edit')}>
              Настроить
            </Button>
          )}
        >
          <Box style={{ whiteSpace: 'pre-wrap' }}>{data.body}</Box>
        </Section>
        {!!data.data_terminal && (
          <Section title="Перенос данных">
            <NoticeBox info>
              Каждая операция занимает 10 минут. Готовый диск появится рядом с ноутбуком.
            </NoticeBox>
            {data.transfer ? (
              <>
                <Box>
                  {data.transfer === 'download' ? 'Скачивание на накопитель' : 'Загрузка с накопителя'}
                </Box>
                <ProgressBar value={data.progress / 100} color="blue">
                  {data.progress}%
                </ProgressBar>
              </>
            ) : (
              <>
                <Button icon="download" disabled={!data.has_files || data.disk} onClick={() => act('download')}>
                  Скачать на накопитель
                </Button>
                <Button icon="upload" disabled={!data.disk_data} onClick={() => act('upload')}>
                  Загрузить с накопителя
                </Button>
                <Button disabled={!data.disk} onClick={() => act('eject')}>
                  Извлечь накопитель
                </Button>
                <Box color="label" mt={1}>
                  {data.disk ? 'Накопитель вставлен.' : 'Для загрузки вставьте диск с данными в ноутбук.'}
                </Box>
              </>
            )}
          </Section>
        )}
      </Window.Content>
    </Window>
  );
};
