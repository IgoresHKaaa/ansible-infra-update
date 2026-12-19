# Ansible Infrastructure Update

## Описание

Автоматизация аудита и безопасного обновления Linux-инфраструктуры

### Поддерживаемое окружение

- Ubuntu 24.04 LTS
- Ubuntu 26.04 LTS

## Компоненты обновления

| Компонент | Описание |
|---|---|
| Kernel | Ядро Linux, модули и заголовочные файлы |
| Linux release | Метаданные текущего выпуска Ubuntu (base-files) |
| Docker | Docker Engine, Docker CLI, Containerd и связанные пакеты |
| Docker Compose | Docker Compose Plugin и пакетные версии Docker Compose |
| APT packages | Остальные системные пакеты APT |

## Функционал

### Аудит

- Определение версии операционной системы и ядра
- Определение версий Docker и Docker Compose
- Получение информации об установленных пакетах
- Получение списка доступных обновлений
- Проверка удерживаемых пакетов
- Проверка состояния системных сервисов
- Получение списка работающих Docker-контейнеров
- Проверка необходимости перезагрузки

### Безопасное обновление

- Проверка поддерживаемой операционной системы
- Проверка целостности DPKG и зависимостей APT
- Проверка свободного места
- Предварительная симуляция обновлений
- Автоматическая классификация пакетов
- Выбор категорий обновления
- Фиксация точных версий пакетов
- Контроль состава и неизменности транзакции
- Запрет удаления и понижения версий пакетов
- Подтверждение резервного копирования и окна обслуживания
- Последовательное обновление серверов
- Остановка обновления при критической ошибке
- Автоматическая перезагрузка при необходимости и наличии разрешения
- Проверка загрузки обновленного ядра
- Проверка фактически установленных версий пакетов
- Формирование итогового отчета

### Healthcheck

- Проверка критических системных сервисов.
- Проверка отсутствия новых неисправных сервисов.
- Проверка доступности Docker daemon.
- Проверка восстановления ранее работающих контейнеров.
- Проверка Docker Health Status.
- Проверка TCP-портов при наличии настроек.
- Проверка HTTP endpoints при наличии настроек.
- Проверка необходимости отложенной перезагрузки.

## Как установить?

В semaphore нужно добавить playbook:
- playbooks/update.yml 

и потом добавить 2 группы переменных, где "infra simulation" - симуляция и аудит установки, а "infra update" - полная установка

### Infra Simulation

Симуляция обновления без установки пакетов
и перезагрузки серверов

```json
{
  "apply_updates": false,
  "preflight_only": false,
  "run_healthcheck": false,
  "allow_reboot": false,
  "backup_verified": false,
  "maintenance_confirmed": false,
  "update_kernel": true,
  "update_linux_release": true,
  "update_docker": true,
  "update_docker_compose": true,
  "update_apt_packages": true
}
```

### Описание переменных

| Переменная | Значение | Описание |
|---|:---:|---|
| `apply_updates` | `false` | Фактическая установка обновлений отключена |
| `preflight_only` | `false` | Отдельный режим предварительной проверки отключен |
| `run_healthcheck` | `false` | Итоговая проверка работоспособности отключена |
| `allow_reboot` | `false` | Автоматическая перезагрузка серверов запрещена |
| `backup_verified` | `false` | Подтверждение резервного копирования не требуется для симуляции |
| `maintenance_confirmed` | `false` | Подтверждение окна обслуживания не требуется для симуляции |
| `update_kernel` | `true` | Включает пакеты ядра Linux в план обновления |
| `update_linux_release` | `true` | Включает обновление метаданных текущего выпуска Ubuntu в план |
| `update_docker` | `true` | Включает Docker Engine, Docker CLI, Containerd и связанные пакеты в план обновления |
| `update_docker_compose` | `true` | Включает пакеты Docker Compose в план обновления |
| `update_apt_packages` | `true` | Включает остальные системные APT-пакеты в план обновления |


### Infra Update

Полное обновление инфраструктуры с предварительными проверками,
автоматической перезагрузкой при необходимости
и итоговым Healthcheck

```json
{
  "apply_updates": true,
  "preflight_only": false,
  "run_healthcheck": true,
  "allow_reboot": true,
  "backup_verified": true,
  "maintenance_confirmed": true,
  "update_kernel": true,
  "update_linux_release": true,
  "update_docker": true,
  "update_docker_compose": true,
  "update_apt_packages": true,
  "check_docker_health": true
}
```

| Переменная | Значение | Описание |
|---|:---:|---|
| `apply_updates` | `true` | Разрешает фактическую установку обновлений |
| `preflight_only` | `false` | Отключает режим выполнения только предварительных проверок. Выполняется полный цикл обновления |
| `run_healthcheck` | `true` | Включает итоговую проверку работоспособности инфраструктуры. При обновлении она выполняется обязательно |
| `allow_reboot` | `true` | Разрешает автоматическую перезагрузку сервера, если она требуется после установки пакетов |
| `backup_verified` | `true` | Подтверждает наличие проверенной резервной копии |
| `maintenance_confirmed` | `true` | Подтверждает согласованное окно обслуживания инфраструктуры |
| `update_kernel` | `true` | Обновляет ядро Linux, модули, заголовочные файлы и связанные пакеты |
| `update_linux_release` | `true` | Обновляет метаданные текущего выпуска Ubuntu через пакет base-files |
| `update_docker` | `true` | Обновляет Docker Engine, Docker CLI, Containerd и связанные пакеты |
| `update_docker_compose` | `true` | Обновляет Docker Compose Plugin и пакетные версии автономного Docker Compose |
| `update_apt_packages` | `true` | Обновляет остальные системные пакеты, управляемые APT |
| `check_docker_health` | `true` | Включает проверку Docker Health Status контейнеров при выполнении Healthcheck |
