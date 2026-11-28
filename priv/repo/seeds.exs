# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     CharityNetwork.Repo.insert!(%CharityNetwork.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

{:ok, user} = DonationNetwork.Accounts.register_user(%{email: "test@test.com"})
user_scope = DonationNetwork.Accounts.Scope.for_user(user)

for category <- [
      %{
        name: "Beds",
        description:
          "All size beds except king size (including mattresses, box springs, and full frames)."
      },
      %{name: "Bedding and Linens", description: "Freshly cleaned bedding and linens."},
      %{name: "Dressers", description: "Dressers, wardrobes, or armoires."},
      %{name: "Mirrors", description: "Mirrors."},
      %{name: "Night Tables", description: "Night tables."},
      %{name: "Bookcases", description: "Bookcases."},
      %{name: "Curtains and Rods", description: "Curtains and rods (5 years or newer)."},
      %{name: "Towels and Facecloths", description: "Towels and facecloths."},
      %{name: "Bath Mats", description: "Bath mats."},
      %{
        name: "Shower Curtains and Hooks",
        description: "New or well cleaned shower curtains and hooks."
      },
      %{name: "Kitchen Tables", description: "Kitchen and dining tables."},
      %{name: "Kitchen Chairs", description: "Kitchen, dining, and office chairs."},
      %{name: "Serving Carts", description: "Serving carts."},
      %{
        name: "Small Appliances",
        description: "Small appliances that are clean and in good working order."
      },
      %{
        name: "Plates, Cups, Saucers, and Bowls",
        description: "Plates, cups, saucers, and bowls."
      },
      %{name: "Serving Dishes and Bowls", description: "Serving dishes and bowls."},
      %{name: "Forks, Knives, and Spoons", description: "forks, knives, and spoons."},
      %{
        name: "Kitchen Utensils",
        description: "Utensils for cooking and preparing food in the kitchen."
      },
      %{name: "Pots and Pans", description: "Pots and pans."},
      %{
        name: "Food Storage Containers",
        description: "New food storage containers such as Tubberware or glass containers."
      },
      %{name: "Tablecloths and Placemats", description: "Tablecloths and placemats."},
      %{
        name: "Buffets, Sideboards, and Hutches",
        description:
          "Buffets, sideboards, and hutches with a maximum size 48\“ x 24\”. Wooden shelves only."
      },
      %{name: "Couches, Sofas, and Love Seats", description: "Couches, sofas, and love seats."},
      %{name: "Armchairs and Ottomans", description: "Armchairs and Ottomans."},
      %{name: "Bookcases and Shelving Units", description: "Bookcases and shelving units."},
      %{name: "Coffee Tables and End Tables", description: "Coffee tables and end tables."},
      %{name: "Lamps", description: "Lamps."},
      %{
        name: "Televisions",
        description: "Newer televisions that are flat screen only (No tube televisions)."
      },
      %{
        name: "TV Stands and Small Entertainment Units",
        description: "TV stands and smal entertainment units with a maximum size 48\“ x 24\”."
      },
      %{name: "Area Rugs", description: "Clean area rugs."},
      %{name: "Room Rugs", description: "Clean room or apartment size rugs."},
      %{name: "Pictures and Art Work", description: "Pictures and other art work."},
      %{name: "Vacuum Cleaners", description: "Vacuum cleaners in good working order."},
      %{name: "Sewing Machines", description: "Sewing machines in good working order."},
      %{name: "Garbage Pails", description: "Clean and functional garbage pails."},
      %{name: "Room Fans", description: "Room fans."},
      %{
        name: "Humidifiers and Dehumidifiers",
        description: "Clean and working humidifiers and dehumidifiers."
      },
      %{name: "Desks", description: "Desks with a maximum size of 48\" x 24\"."},
      %{name: "Computers", description: "Computers in good working order."},
      %{name: "Small Fridges", description: "Small drink fridges."}
    ] do
  {:ok, _} = DonationNetwork.Needs.create_category(user_scope, category)
end
