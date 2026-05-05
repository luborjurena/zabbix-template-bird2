# Zabbix Template for Bird2 BGP Monitoring

This project provides Zabbix monitoring templates and scripts for the Bird BGP daemon.

## Files

- `scripts/bird_bgp_discovery.sh`: Discovers BGP protocols for Zabbix LLD
- `scripts/bird_bgp_state.sh`: Checks BGP session state (1=Established, 0=other)
- `scripts/bird_bgp_routes.sh`: Returns route counts (imported/exported/preferred) as JSON
- `scripts/bird_proc_running.sh`: Checks if Bird daemon is running (1=running, 0=not)
- `zabbix_agentd.conf.d/userparameter_bird.conf`: Zabbix agent user parameters

## Installation

1. Copy scripts to `/etc/zabbix/scripts/`
2. Copy `userparameter_bird.conf` to `/etc/zabbix/zabbix_agentd.conf.d/`
3. Ensure Zabbix agent can run `sudo /usr/sbin/birdc` (configure sudoers)
4. Restart Zabbix agent
5. Import the Zabbix template (not included, create based on user parameters)

## Usage

The scripts use `birdc` to query Bird daemon. Ensure Bird is running and accessible.

User parameters:
- `bird.bgp.discovery`: JSON discovery data
- `bird.bgp.state[name]`: Session state for protocol 'name'
- `bird.bgp.routes[name]`: Route counts for protocol 'name'
- `bird.proc.running`: Daemon running status (1=running, 0=not)