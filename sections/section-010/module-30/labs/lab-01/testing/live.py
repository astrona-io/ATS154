# The lab's own checks. check.py runs this file with wants(), answers(),
# ip_json(), exists() and read() defined.
REPORT = WORKSPACE + '/report.txt'


def sensor():
    """ip -j link show sensor0, or a failed check when it is gone."""
    links = ip_json('link', 'show')
    for link in links:
        if link.get('ifname') == 'sensor0':
            return link
    raise AssertionError('The interface sensor0 is missing; end the lab and start it again')


def report(key):
    assert exists(REPORT), 'Missing ' + REPORT
    value = answers(REPORT).get(key)
    assert value, 'report.txt has no ' + key + '= line'
    return value


if wants('link-state'):
    assert 'UP' in sensor().get('flags', []), 'sensor0 is still switched off'

if wants('mac-report'):
    mac = sensor()['address'].lower()
    assert report('mac').lower() == mac, 'mac= is not the MAC address of sensor0'

if wants('address-report'):
    sensor()
    addresses = [a['local'] for entry in ip_json('-4', 'addr', 'show', 'dev', 'sensor0')
                 for a in entry.get('addr_info', [])]
    assert addresses, 'sensor0 has no IPv4 address; end the lab and start it again'
    assert report('ipv4').split('/')[0] in addresses, 'ipv4= is not the IPv4 address of sensor0'

if wants('default-interface'):
    routes = ip_json('route', 'show', 'default')
    assert routes, 'The VM has no default route'
    assert report('default') == routes[0]['dev'], 'default= is not the interface of the default route'
