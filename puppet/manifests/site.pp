package { 'nginx':
  ensure => installed,
}

package { 'nagios4':
  ensure => installed,
}

package { 'apache2':
  ensure => installed,
}

service { 'nginx':
  ensure  => running,
  enable  => true,
  require => Package['nginx'],
}

service { 'edumanage-backend':
  ensure => running,
  enable => true,
}

service { 'nagios4':
  ensure  => running,
  enable  => true,
  require => Package['nagios4'],
}

service { 'apache2':
  ensure  => running,
  enable  => true,
  require => Package['apache2'],
}
