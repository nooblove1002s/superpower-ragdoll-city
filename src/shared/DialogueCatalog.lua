-- Shared dialogue content. Add entries by NPC role without changing the UI.
local DialogueCatalog = {}

DialogueCatalog.Quick = {
	Civilian = {
		{ id = "hello", text = "Hey. Have you seen anything unusual around here?", reply = "Not really. Just another day in the city." },
		{ id = "city", text = "How's the neighborhood doing?", reply = "Busy, but most people look out for each other." },
		{ id = "work", text = "Do you work nearby?", reply = "Yeah, I'm around here most weekdays." },
		{ id = "directions", text = "Can you point me toward the main street?", reply = "Follow the sidewalk past the next intersection." },
		{ id = "weather", text = "Nice day, isn't it?", reply = "I'll take sunshine over a storm any day." },
	},
	Worker = {
		{ id = "shift", text = "How's work going?", reply = "Busy shift. There is always something to do." },
		{ id = "building", text = "What happens in this building?", reply = "Offices, meeting rooms, and a lobby downstairs." },
		{ id = "break", text = "Are you on a break?", reply = "Just taking a short breather before I get back to it." },
		{ id = "elevator", text = "Where is the elevator?", reply = "The elevator lobby is beside the main reception area." },
	},
	Security = {
		{ id = "access", text = "Is this building open to visitors?", reply = "The lobby is open. Some floors require permission." },
		{ id = "duty", text = "How is your shift?", reply = "Quiet so far. I keep an eye on the entrances." },
		{ id = "help", text = "Who should I contact for help?", reply = "Reception can direct you to the right person." },
	},
	Police = {
		{ id = "status", text = "Anything happening nearby?", reply = "We're keeping the area calm. Let us know if you see a problem." },
		{ id = "directions", text = "Where is the station?", reply = "The station is marked on the city map." },
		{ id = "safety", text = "Any advice for staying safe?", reply = "Stay aware of your surroundings and move away from trouble." },
	},
	Medical = {
		{ id = "shift", text = "How is the hospital today?", reply = "Busy, but the team is handling things." },
		{ id = "help", text = "Where can visitors go?", reply = "Please check in at the front desk first." },
	},
	Hero = {
		{ id = "mission", text = "What's your priority right now?", reply = "Keeping people safe and helping where I can." },
		{ id = "power", text = "How do you use your abilities responsibly?", reply = "I focus on protecting people and avoiding unnecessary damage." },
		{ id = "city", text = "Do you know this city well?", reply = "Well enough to know that every neighborhood matters." },
	},
	Villain = {
		{ id = "intent", text = "What are you planning?", reply = "That depends on whether you plan to get in my way." },
		{ id = "warning", text = "You should leave people out of this.", reply = "We'll see how this plays out." },
		{ id = "identity", text = "Who are you supposed to be?", reply = "Someone you should probably remember." },
	},
}

DialogueCatalog.Advanced = {
	Civilian = {
		{ id = "family", topic = "Life", text = "My family has lived around here for years. The city changes, but familiar faces make it feel like home." },
		{ id = "commute", topic = "Life", text = "The morning commute gets crowded. I usually walk when the weather is good." },
		{ id = "shops", topic = "Neighborhood", text = "There are a few good shops along the main road. I try to support the local places." },
		{ id = "construction", topic = "Neighborhood", text = "That construction project has been going on for a while. I hope they finish the sidewalks too." },
		{ id = "weekend", topic = "Life", text = "Weekends are calmer. People take their time and the cafes fill up." },
		{ id = "sighting", topic = "City events", text = "I heard a loud noise earlier, but I didn't get close. I stayed somewhere safe." },
		{ id = "transit", topic = "Getting around", text = "The bus stop is near the next intersection. The map should show the route." },
		{ id = "weather", topic = "Life", text = "Weather changes quickly here. I always check before heading out." },
	},
	Worker = {
		{ id = "projects", topic = "Work", text = "Our team is working on a few projects at once. We split tasks and meet to compare progress." },
		{ id = "meetings", topic = "Work", text = "Most meetings happen in the conference rooms. The small rooms are easier for quick discussions." },
		{ id = "office", topic = "Building", text = "The office has several floors. Reception is downstairs, and the elevators serve the upper levels." },
		{ id = "lunch", topic = "Life", text = "A few of us go out for lunch. There are places within walking distance." },
		{ id = "equipment", topic = "Work", text = "If a computer or desk needs attention, we log it with building support." },
		{ id = "visitors", topic = "Building", text = "Visitors check in at reception. Staff can help them find the correct floor." },
	},
	Security = {
		{ id = "routine", topic = "Security", text = "I check the entrances, keep the lobby clear, and help visitors find reception." },
		{ id = "access", topic = "Building", text = "Some areas are staff-only. If you have an appointment, reception can verify where you need to go." },
		{ id = "incident", topic = "Security", text = "If something seems unsafe, I report it and help people move away from the area." },
		{ id = "night", topic = "Security", text = "Evening shifts are quieter, but we still check every public entrance." },
	},
	Police = {
		{ id = "patrol", topic = "Duty", text = "Patrols help us stay familiar with the neighborhood and speak with local residents." },
		{ id = "community", topic = "Community", text = "Good information from residents helps us understand what the neighborhood needs." },
		{ id = "emergency", topic = "Safety", text = "If there is an emergency, move somewhere safe and contact local emergency services." },
		{ id = "traffic", topic = "City", text = "Traffic gets heavy near the business district. Drivers should watch for people crossing." },
	},
	Medical = {
		{ id = "care", topic = "Hospital", text = "Our job is to help people get the care they need. The front desk can guide visitors." },
		{ id = "team", topic = "Hospital", text = "Doctors, nurses, technicians, and support staff all work together here." },
		{ id = "visiting", topic = "Hospital", text = "Visitor guidance depends on the unit. Please check in at reception." },
	},
	Hero = {
		{ id = "responsibility", topic = "Hero work", text = "Having abilities means thinking about the people nearby before acting. Protecting the city comes first." },
		{ id = "training", topic = "Hero work", text = "I practice control as much as strength. Precision matters when people are nearby." },
		{ id = "team", topic = "Hero work", text = "A good team communicates, looks after civilians, and knows when to ask for help." },
		{ id = "threat", topic = "City events", text = "If trouble starts, help people reach a safe place. I'll focus on keeping the danger away from them." },
	},
	Villain = {
		{ id = "ambition", topic = "Plans", text = "People talk about power as if it solves everything. They rarely agree on what should happen next." },
		{ id = "rival", topic = "Rivals", text = "There are others who think they can stop me. I pay attention to all of them." },
		{ id = "warning", topic = "Warnings", text = "Stay out of my plans and this conversation can remain polite." },
		{ id = "city", topic = "City", text = "This city is full of people who think tomorrow will look just like today." },
	},
}

function DialogueCatalog.Get(role, mode)
	local group = DialogueCatalog[mode] or DialogueCatalog.Quick
	return group[role] or group.Civilian
end

return DialogueCatalog
