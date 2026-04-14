class Puppet:
    """
    Класс Puppet для настройки сети.
    Предназначен для управления сетевыми конфигурациями.
    """

    def __init__(self, hostname=None, ip_address=None, subnet_mask="255.255.255.0", gateway=None):
        """
        Инициализация объекта Puppet.

        :param hostname: Имя хоста
        :param ip_address: IP-адрес
        :param subnet_mask: Маска подсети
        :param gateway: Шлюз по умолчанию
        """
        self.hostname = hostname
        self.ip_address = ip_address
        self.subnet_mask = subnet_mask
        self.gateway = gateway
        self.dns_servers = []
        self.network_configured = False

    def set_hostname(self, hostname):
        """
        Установить имя хоста.

        :param hostname: Имя хоста
        :return: self для цепочки вызовов
        """
        self.hostname = hostname
        return self

    def set_ip(self, ip_address, subnet_mask="255.255.255.0", gateway=None):
        """
        Настроить IP-адрес.

        :param ip_address: IP-адрес
        :param subnet_mask: Маска подсети
        :param gateway: Шлюз по умолчанию
        :return: self для цепочки вызовов
        """
        self.ip_address = ip_address
        self.subnet_mask = subnet_mask
        self.gateway = gateway
        return self

    def add_dns_server(self, dns_server):
        """
        Добавить DNS-сервер.

        :param dns_server: Адрес DNS-сервера
        :return: self для цепочки вызовов
        """
        if dns_server not in self.dns_servers:
            self.dns_servers.append(dns_server)
        return self

    def configure_network(self):
        """
        Применить сетевую конфигурацию.

        :return: Статус конфигурации
        """
        if not self.ip_address:
            raise ValueError("IP-адрес не указан")
        
        self.network_configured = True
        return {
            "status": "configured",
            "hostname": self.hostname,
            "ip_address": self.ip_address,
            "subnet_mask": self.subnet_mask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers
        }

    def get_config(self):
        """
        Получить текущую конфигурацию.

        :return: Словарь с текущими настройками
        """
        return {
            "hostname": self.hostname,
            "ip_address": self.ip_address,
            "subnet_mask": self.subnet_mask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers,
            "configured": self.network_configured
        }

    def reset(self):
        """
        Сбросить все настройки к значениям по умолчанию.

        :return: self для цепочки вызовов
        """
        self.hostname = None
        self.ip_address = None
        self.subnet_mask = "255.255.255.0"
        self.gateway = None
        self.dns_servers = []
        self.network_configured = False
        return self

    def __str__(self):
        """
        Строковое представление объекта.

        :return: Строка с информацией о конфигурации
        """
        status = "configured" if self.network_configured else "not configured"
        return f"Puppet({self.hostname or 'no hostname'}, {self.ip_address or 'no IP'}) - {status}"
