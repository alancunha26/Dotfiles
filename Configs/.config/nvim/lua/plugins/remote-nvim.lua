-- The remote server listens on 0.0.0.0 without auth (hardcoded upstream), so
-- only use it on the home LAN: ~/.ssh/config points root-mbp at its LAN IP and
-- the Mac's authorized_keys accepts this key only from 192.168.10.0/24.
return {
  'amitds1997/remote-nvim.nvim',
  version = '*',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    'nvim-telescope/telescope.nvim',
  },
  cmd = { 'RemoteStart', 'RemoteStop', 'RemoteInfo', 'RemoteCleanup', 'RemoteConfigDel', 'RemoteLog' },
  config = true,
}
