return {version=12,pkgs={{dir="/home/sticks/.local/share/nvim/lazy/noice.nvim",source="lazy",spec=function()
return {
  -- nui.nvim can be lazy loaded
  { "MunifTanjim/nui.nvim", lazy = true },
  {
    "folke/noice.nvim",
  },
}

end,file="lazy.lua",name="noice.nvim",},{dir="/home/sticks/.local/share/nvim/lazy/plenary.nvim",source="lazy",spec={"nvim-lua/plenary.nvim",lazy=true,},file="community",name="plenary.nvim",},{dir="/home/sticks/.local/share/nvim/lazy/telescope.nvim",source="rockspec",spec={"telescope.nvim",specs={{"nvim-lua/plenary.nvim",lazy=true,},},build=false,},file="telescope.nvim-scm-1.rockspec",name="telescope.nvim",},},}