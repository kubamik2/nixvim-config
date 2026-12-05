inputs: {
  plugins.sidekick = {
    enable = true;
    settings = {
      nes.enabled = false;
      cli = {
        tools.antigravity.cmd = [ "agy" ];
      };
    };
  };
  keymaps = [
    {
      mode = "n";
      key = "<leader>aa";
      action = "<cmd>lua require('sidekick.cli').toggle({ name = 'antigravity', focus = true })<cr>";
      options = {
        desc = "Toggle Antigravity";
      };
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>as";
      action = "<cmd>lua require('sidekick.cli').send({ name = 'antigravity', msg = '{this}' })<cr>";
      options = {
        desc = "Send selection/context to Antigravity";
      };
    }
    {
      mode = "n";
      key = "<leader>ap";
      action = "<cmd>lua require('sidekick.cli').prompt({ name = 'antigravity' })<cr>";
      options = {
        desc = "Antigravity prompt";
      };
    }
  ];
}
