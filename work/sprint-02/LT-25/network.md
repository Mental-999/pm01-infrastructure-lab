# S2-03 Отчет по сетевой защите — Вариант 2.5 (LT-25)
**Компания:** LogiTrans / Склад №5  
**Автор:** Артём Харин  
**Код варианта:** LT-25  

---

## 1. Топология и адресация

| Устройство | Интерфейс | VLAN | IP-адрес / маска | Шлюз |
|---|---|---|---|---|
| PC-WH | SW1 Fa0/2 | 30 | 10.25.30.10/24 | 10.25.30.1 |
| PC-DISP | SW2 Fa0/4 | 30 | 10.25.30.11/24 | 10.25.30.1 |
| SRV | SW2 Fa0/6 | 40 | 10.25.40.10/24 | 10.25.40.1 |
| R1 | Gi0/0.30 | 30 | 10.25.30.1/24 | — |
| R1 | Gi0/0.40 | 40 | 10.25.40.1/24 | — |

### Транки

| Соединение | Порты | Разрешённые VLAN |
|---|---|---|
| SW1 ↔ SW2 | SW1 Gi0/1 ↔ SW2 Gi0/2 | 30, 40 |
| SW2 ↔ R1 | SW2 Gi0/1 ↔ R1 Gi0/0 | 30, 40 |

---

## 2. Настройка VLAN и Trunk

### SW1
- **Fa0/2** — access, VLAN 30 (PC-WH)
- **Gi0/1** — trunk, allowed VLAN 30,40

### SW2
- **Fa0/4** — access, VLAN 30 (PC-DISP)
- **Fa0/6** — access, VLAN 40 (SRV)
- **Gi0/2** — trunk, allowed VLAN 30,40
- **Gi0/1** — trunk, allowed VLAN 30,40

---

## 3. Настройка ACL (политика безопасности)

На R1 настроен расширенный ACL **S2_USERS**, применённый на интерфейсе **Gi0/0.30** (вход из VLAN 30):

| Правило | Действие | Условие |
|---|---|---|
| 10 | permit | TCP порт 80 (HTTP) к серверу 10.25.40.10 |
| 20 | deny | Весь остальной трафик из VLAN 30 в VLAN 40 (включая ICMP) |
| 30 | permit | Весь остальной трафик (`permit ip any any`) |

```ios
ip access-list extended S2_USERS
 permit tcp 10.25.30.0 0.0.0.255 host 10.25.40.10 eq www
 deny ip 10.25.30.0 0.0.0.255 10.25.40.0 0.0.0.255
 permit ip any any
4. Результаты проверок
Проверка	До ACL	После ACL
PC-WH → 10.25.30.1 (шлюз)	0% loss	0% loss
PC-WH → 10.25.40.10 (SRV, ping)	0% loss	100% loss (ICMP заблокирован)
PC-DISP → 10.25.40.10 (SRV, ping)	0% loss	100% loss
PC-WH → 10.25.30.11 (PC-DISP)	0% loss	0% loss
HTTP http://10.25.40.10 (PC-WH)	Открывается	Открывается (TCP 80 разрешён)
Вывод: политика безопасности работает корректно — HTTP к серверу разрешён, остальной трафик из VLAN 30 в VLAN 40 (включая ping) заблокирован.

5. Доказательства (скриншоты)
SW1: show vlan brief, show interfaces trunk

SW2: show vlan brief, show interfaces trunk

R1: show ip interface brief, show ip route, show access-lists, show ip interface Gi0/0.30

PC-WH: ping до/после ACL, Web Browser http://10.25.40.10

PC-DISP: ping 10.25.40.10 после ACL
