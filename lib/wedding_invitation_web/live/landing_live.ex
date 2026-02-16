defmodule WeddingInvitationWeb.LandingLive do
  use WeddingInvitationWeb, :live_view

  @impl true
  def mount(_params, _session, socket) do
    socket =
      socket
      |> assign(:couple_left, %{name: "ASHLEY JENSEN", bio: sample_bio(:ashley)})
      |> assign(:couple_right, %{name: "JEFF FARR", bio: sample_bio(:jeff)})
      |> assign(:wedding_date, "JULY 8, 2017")
      |> assign(:hero_image, hero_image())
      |> assign(:gallery, gallery_images())

    {:ok, socket}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="min-h-screen bg-stone-50 text-stone-800">
      <!-- HERO -->
      <section
        class="relative h-[70vh] min-h-[520px] w-full bg-cover bg-center"
        style={"background-image: url('#{@hero_image}');"}
      >
        <div class="absolute inset-0 bg-black/40"></div>

        <div class="relative mx-auto flex h-full max-w-6xl flex-col items-center justify-center px-5 text-center text-white">
          <p class="mb-4 tracking-[0.25em] text-xs md:text-sm">ARE GETTING MARRIED</p>

          <h1 class="text-4xl font-semibold tracking-[0.15em] md:text-6xl">
            ASHLEY <span class="font-light tracking-[0.25em]">and</span> JEFF
          </h1>

          <p class="mt-4 text-sm tracking-[0.25em] md:text-base"><%= @wedding_date %></p>

          <div class="mt-10 flex items-center gap-3">
            <a href="#details"
               class="rounded-full bg-white/90 px-6 py-3 text-xs font-semibold tracking-[0.2em] text-stone-900 shadow hover:bg-white">
              VIEW DETAILS
            </a>
            <a href="#gallery"
               class="rounded-full border border-white/70 bg-white/0 px-6 py-3 text-xs font-semibold tracking-[0.2em] text-white hover:bg-white/10">
              PHOTOS
            </a>
          </div>
        </div>
      </section>

      <!-- INTRO -->
      <section class="mx-auto max-w-6xl px-5 py-14 md:py-20">
        <div class="grid gap-10 md:grid-cols-2 md:gap-16">
          <div>
            <h2 class="text-sm font-semibold tracking-[0.25em] text-stone-900"><%= @couple_left.name %></h2>
            <div class="mt-4 h-px w-20 bg-stone-200"></div>
            <p class="mt-6 leading-7 text-stone-600"><%= @couple_left.bio %></p>
          </div>

          <div>
            <h2 class="text-sm font-semibold tracking-[0.25em] text-stone-900"><%= @couple_right.name %></h2>
            <div class="mt-4 h-px w-20 bg-stone-200"></div>
            <p class="mt-6 leading-7 text-stone-600"><%= @couple_right.bio %></p>

            <div class="mt-10 flex flex-col items-center justify-center rounded-2xl border border-stone-200 bg-white px-6 py-10 text-center shadow-sm">
              <div class="h-px w-16 bg-stone-200"></div>
              <p class="mt-6 max-w-md text-sm italic leading-7 text-stone-500">
                “Sometimes the greatest adventure is not where you go,
                but who you’re with.”
              </p>
              <div class="mt-6 h-px w-16 bg-stone-200"></div>
            </div>
          </div>
        </div>
      </section>

      <!-- GALLERY -->
      <section id="gallery" class="bg-stone-100/60">
        <div class="mx-auto max-w-6xl px-5 py-14 md:py-20">
          <div class="grid gap-6 md:grid-cols-12 md:gap-8">
            <div class="md:col-span-7">
              <div class="overflow-hidden rounded-3xl shadow">
                <img
                  src={Enum.at(@gallery, 0)}
                  alt="gallery-1"
                  class="h-[340px] w-full object-cover md:h-[420px]"
                  loading="lazy"
                />
              </div>
            </div>

            <div class="md:col-span-5">
              <!-- Mobile: horizontal swipe -->
              <div class="md:hidden">
                <div class="flex gap-4 overflow-x-auto pb-2 [-ms-overflow-style:none] [scrollbar-width:none] [&::-webkit-scrollbar]:hidden">
                  <%= for url <- Enum.drop(@gallery, 1) do %>
                    <div class="min-w-[240px] overflow-hidden rounded-3xl shadow">
                      <img src={url} alt="gallery" class="h-[220px] w-[240px] object-cover" loading="lazy" />
                    </div>
                  <% end %>
                </div>
                <p class="mt-3 text-xs tracking-[0.2em] text-stone-500">SWIPE →</p>
              </div>

              <!-- Desktop: stacked -->
              <div class="hidden md:flex md:flex-col md:gap-6">
                <div class="overflow-hidden rounded-3xl shadow">
                  <img src={Enum.at(@gallery, 1)} alt="gallery-2" class="h-[200px] w-full object-cover" loading="lazy" />
                </div>
                <div class="overflow-hidden rounded-3xl shadow">
                  <img src={Enum.at(@gallery, 2)} alt="gallery-3" class="h-[200px] w-full object-cover" loading="lazy" />
                </div>
              </div>
            </div>
          </div>
        </div>
      </section>

      <!-- DETAILS -->
      <section id="details" class="bg-[#efe9df]">
        <div class="mx-auto max-w-6xl px-5 py-14 md:py-20">
          <div class="text-center">
            <h3 class="text-sm font-semibold tracking-[0.35em] text-stone-800">WEDDING DETAILS</h3>
            <div class="mx-auto mt-5 h-px w-24 bg-stone-300/80"></div>
          </div>

          <div class="mt-12 grid gap-10 md:grid-cols-3 md:gap-8">
            <div>
              <h4 class="text-xs font-semibold tracking-[0.25em] text-stone-800">LOCATION</h4>
              <p class="mt-4 text-sm leading-7 text-stone-700">
                Ceremony & reception at a cozy venue surrounded by nature. Parking available on-site.
              </p>
              <a href="#" class="mt-4 inline-block text-xs font-semibold tracking-[0.2em] text-stone-800 underline underline-offset-4">
                VIEW MAP
              </a>
            </div>

            <div>
              <h4 class="text-xs font-semibold tracking-[0.25em] text-stone-800">TRANSPORTATION</h4>
              <p class="mt-4 text-sm leading-7 text-stone-700">
                Shuttle runs from the main station every 30 minutes. Ride-share drop-off is available at the entrance.
              </p>
              <a href="#" class="mt-4 inline-block text-xs font-semibold tracking-[0.2em] text-stone-800 underline underline-offset-4">
                SHUTTLE INFO
              </a>
            </div>

            <div>
              <h4 class="text-xs font-semibold tracking-[0.25em] text-stone-800">ACCOMMODATIONS</h4>
              <p class="mt-4 text-sm leading-7 text-stone-700">
                We reserved a small room block at nearby hotels. Ask for the “Ashley & Jeff” rate.
              </p>
              <a href="#" class="mt-4 inline-block text-xs font-semibold tracking-[0.2em] text-stone-800 underline underline-offset-4">
                VIEW HOTELS
              </a>
            </div>
          </div>

          <div class="mt-14 rounded-3xl bg-white/70 p-6 shadow-sm md:p-10">
            <div class="flex flex-wrap items-center justify-center gap-6 md:gap-10">
              <.time_item icon="🚌" label="Shuttle Departs" time="3:45PM" />
              <.time_item icon="💍" label="Ceremony Begins" time="4:30PM" />
              <.time_item icon="🥂" label="Cocktail Hour" time="5:30PM" />
              <.time_item icon="🍽️" label="Dinner Served" time="6:30PM" />
              <.time_item icon="🎉" label="Dancing" time="8:00PM" />
            </div>
          </div>
        </div>
      </section>

      <footer class="bg-stone-900">
        <div class="mx-auto max-w-6xl px-5 py-10 text-center text-stone-200">
          <p class="text-xs tracking-[0.25em]">WEDDING INVITATION</p>
          <p class="mt-3 text-sm text-stone-400">Built with Phoenix • LiveView • Tailwind</p>
        </div>
      </footer>
    </div>
    """
  end

  # ---------- components ----------
  attr :icon, :string, required: true
  attr :label, :string, required: true
  attr :time, :string, required: true
  defp time_item(assigns) do
    ~H"""
    <div class="flex w-[140px] flex-col items-center text-center">
      <div class="flex h-12 w-12 items-center justify-center rounded-2xl bg-stone-100 text-xl shadow-sm">
        <%= @icon %>
      </div>
      <p class="mt-3 text-[11px] font-semibold tracking-[0.2em] text-stone-700"><%= @label %></p>
      <p class="mt-1 text-sm font-semibold text-stone-900"><%= @time %></p>
    </div>
    """
  end

  # ---------- helpers ----------
  defp hero_image do
    "https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=2400&q=80"
  end

  defp gallery_images do
    [
      "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?auto=format&fit=crop&w=2400&q=80",
      "https://images.unsplash.com/photo-1520975693411-7d5a3f0b2b07?auto=format&fit=crop&w=2400&q=80",
      "https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=2400&q=80"
    ]
  end

  defp sample_bio(:ashley) do
    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Integer vitae neque a metus faucibus aliquet.
    Duis tincidunt, leo a laoreet sodales, purus nibh feugiat libero, id porttitor ipsum nulla sit amet quam."
  end

  defp sample_bio(:jeff) do
    "Sed ut perspiciatis unde omnis iste natus error sit voluptatem accusantium doloremque laudantium.
    Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit, sed quia consequuntur magni."
  end
end
