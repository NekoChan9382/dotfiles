---@type vim.lsp.Config
-- Try to find pyrefly in pyenv environment, fallback to system PATH
local function find_pyrefly()
    -- Check pyenv shims first (most common case)
    local shim_path = vim.fn.expand('~/.pyenv/shims/pyrefly')
    if vim.fn.executable(shim_path) == 1 then
        return shim_path
    end
    
    -- Check current pyenv version
    local pyenv_version = vim.fn.trim(vim.fn.system('pyenv version-name 2>/dev/null || echo ""'))
    if pyenv_version ~= '' then
        local version_path = vim.fn.expand('~/.pyenv/versions/' .. pyenv_version .. '/bin/pyrefly')
        if vim.fn.executable(version_path) == 1 then
            return version_path
        end
    end
    
    -- Fallback to system PATH
    return 'pyrefly'
end

return {
    cmd = { find_pyrefly(), 'lsp' },
    filetypes = { 'python' },
    root_markers = {
      'pyrefly.toml',
      'pyproject.toml',
      'setup.py',
      'setup.cfg',
      'requirements.txt',
      'Pipfile',
      '.git',
    },
    on_exit = function(code, _, _)
      vim.notify('Closing Pyrefly LSP exited with code: ' .. code, vim.log.levels.INFO)
    end,
  }