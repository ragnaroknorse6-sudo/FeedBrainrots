const fs=require('fs');const E=(p,f)=>{const s=fs.readFileSync(p,'utf8');const out=f(s.replace(/\r\n/g,'\n'));fs.writeFileSync(p,out)};
const R=(s,a,b)=>{if(typeof a==='string'?!s.includes(a):!a.test(s))throw Error('no match: '+String(a).slice(0,90));return s.replace(a,typeof b==='string'?()=>b:b)};
const C='client/Controllers/',K='shared/Config/',UI='client/UI/';
const rgb=(r,g,b)=>`Color3.fromRGB(${r}, ${g}, ${b})`;
// ---- theme
E(K+'UiTheme.luau',s=>{const col={Green:[111,211,176],Orange:[255,184,120],Yellow:[255,214,121],Red:[255,157,138],Blue:[143,208,238],Grey:[230,222,205],Panel:[255,250,240],PanelHeader:[255,250,240],Text:[37,68,77],TextDark:[37,68,77],Outline:[232,222,200],TabActive:[255,214,121],TabInactive:[246,238,223]};
for(const k in col)s=R(s,new RegExp(`(\\b${k} = )Color3\\.fromRGB\\([^)]*\\)`),(m,a)=>a+rgb(...col[k]));
s=R(s,'		TabActive =','		Field = Color3.fromRGB(255, 255, 255), -- behind typed text\n		TabActive =');
s=R(s,'-- corner radius, outlines and default sizes. Brainrot Toon style: bright fills,\n-- thick dark outlines.','-- corner radius, outlines and default sizes. Calm style: warm cream, soft\n-- pastel buttons, dark ink text and no hard outlines (Config.Hud for the HUD).');
s=R(s,'Corner = UDim.new(0, 14)','Corner = UDim.new(0, 26)');s=R(s,'SmallCorner = UDim.new(0, 8)','SmallCorner = UDim.new(0, 18)');
s=R(s,'Outline = { Thickness = 3, TextThickness = 2 }','Outline = { Thickness = 2, TextThickness = 0 }');s=R(s,'Gotham'+'Bold','BuilderSansBold');
s=R(s,'Dot = UDim2.fromOffset(16, 16)','Dot = UDim2.fromOffset(16, 16)');return R(s,'Header = 52, -- px','Header = 60, -- px')});
E(UI+'Components/Style.luau',s=>R(s,'	local s = Instance.new("UIStroke")\n	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual','	if THEME.Outline.TextThickness <= 0 then\n		return\n	end\n	local s = Instance.new("UIStroke")\n	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual'));
E(UI+'Components/Button.luau',s=>{s=R(s,'		Style.corner(root)\n		Style.outline(root)\n','		Style.corner(root, ROUND)\n');s=R(s,'export type Props','local ROUND = UDim.new(0.5, 0)\n\nexport type Props');return R(s,'-- Toon button: coloured fill, dark outline, outlined label, optional icon,\n-- bounce','-- Pill button: soft coloured fill, dark label, optional icon, bounce')});
E(UI+'Components/TabBar.luau',s=>R(s,'		Style.corner(b.Instance, THEME.SmallCorner)\n',''));
E(UI+'Components/Panel.luau',s=>{s=R(s,'local Button = require(script.Parent.Button)','local Icon = require(script.Parent.Parent.Icon)\nlocal Menu = require(script.Parent.Parent.Menu)\nlocal Button = require(script.Parent.Button)');
s=R(s,'-- Window with a title header, close X and a Content frame','-- Window with a title, a back arrow to the main menu, a close cross and a\n-- Content frame');
s=R(s,/	local half = sizes\.CloseButton \/ 2\n[\s\S]*?\n	\}\)\n\n	local player/,`	local inset = sizes.Header / 2 + 4
	local function corner(name: string, color: string, position: UDim2, onClick: () -> ()): Button.Button
		local made = Button.new({
			Color = color,
			Size = UDim2.fromOffset(sizes.CloseButton, sizes.CloseButton),
			AnchorPoint = Vector2.new(0.5, 0.5),
			Position = position,
			Sound = THEME.Sounds.Close,
			OnClick = onClick,
			Parent = frame,
		})
		local icon = Icon.new(name, UDim2.fromScale(0.6, 0.6), made.Instance)
		icon.AnchorPoint = Vector2.new(0.5, 0.5)
		icon.Position = UDim2.fromScale(0.5, 0.5)
		return made
	end
	self._close = corner("close", "Red", UDim2.new(1, -inset, 0, inset), function()
		(self :: any):Close()
	end)
	self._back = corner("back", "TabInactive", UDim2.fromOffset(inset, inset), function()
		(self :: any):Close()
		Menu.request()
	end)

	local player`);
s=R(s,'		_close = (nil :: any) :: Button.Button,\n','		_close = (nil :: any) :: Button.Button,\n		_back = (nil :: any) :: Button.Button,\n');return R(s,'	self._close:Destroy()\n','	self._close:Destroy()\n	self._back:Destroy()\n')});
for(const f of ['AdminController','SocialController'])E(C+f+'.luau',s=>s.replace(/BackgroundColor3 = THEME\.Colors\.Text\b/g,'BackgroundColor3 = THEME.Colors.Field'));
// ---- hud buttons -> menu entries
const menu={Inventory:['Inventory',0],Login:['Daily',1],Spin:['Spin',1],Quest:['Quests',1],Index:['Index',1],Settings:['Settings',0],Social:['Friends',0],Rebirth:['Rebirth',1],Gift:['Gifts',1]};
for(const f in menu)E(C+f+'Controller.luau',s=>{const[id,kept]=menu[f];
 s=R(s,/	local hud = Instance\.new\("ScreenGui"\)[\s\S]*?	hud\.Parent = [^\n]*\n/,`	${kept?'hudButton = ':''}Menu.button("${id}", function()\n${f==='Social'?'		refreshBoost()\n':''}		panel:Toggle()\n	end)\n`);
 s=s.replace('local hudButton: Button.Button','local hudButton: Menu.Entry');
 s=R(s,/(local Panel = require\([^\n]*\n)/,(m)=>m+'local Menu = require(script.Parent.Parent.UI.Menu)\n');
 s=s.replace(/	hudButton:SetText\((?:[^\n]*|\n[\s\S]*?\n	)\)\n(?=	hudButton)/,'').replace(/	hudButton:SetColor\([^\n]*\n/,'');return s});
E(C+'IndexController.luau',s=>R(s,'hudButton:SetDot(ready > 0)','hudButton:SetBadge(ready)'));E(C+'SpinController.luau',s=>R(s,'hudButton:SetDot(count > 0)','hudButton:SetBadge(count)'));
E(C+'RebirthController.luau',s=>{s=s.replace('		hudButton:SetText(LOOK.ButtonText)\n','');return s});
E(C+'GiftController.luau',s=>{const a=s.indexOf('local function refreshHud('),b=s.indexOf('local function refreshCards(');
 s=s.slice(0,a)+`local function refreshHud(claimed: number, played: number)
	local ready = Gifts.anyReady(LIST, claimed, played)
	local nextIndex = Gifts.nextLocked(LIST, played)
	hudButton:SetDot(ready)
	Goal.set("GiftReady", if ready then readyGoal else nil)
	Goal.set(
		"GiftNext",
		if nextIndex
			then {
				icon = "gift",
				text = string.format(
					GOAL.GiftNextText,
					clock(Gifts.secondsLeft(LIST, nextIndex, played))
				),
				progress = Gifts.progress(LIST, nextIndex, played),
				onClick = openPanel,
			}
			else nil
	)
end

`+s.slice(b);
 s=R(s,'	hudButton.Instance.Visible = loaded\n','	hudButton:SetVisible(loaded)\n');
 s=R(s,'local function clock(','local function openPanel()\n	panel:Toggle()\nend\n\nlocal readyGoal: Goal.Goal =\n	{ icon = "gift", text = GOAL.GiftReadyText, done = true, onClick = openPanel }\n\nlocal function clock(');
 s=R(s,'local Menu = require','local Goal = require(script.Parent.Parent.UI.Goal)\nlocal Menu = require');
 s=s.replace(/local fill: Frame\n/,'').replace(/local wasReady = [^\n]*\n/,'').replace(/local ButtonFx = [^\n]*\n/,'');
 return R(s,'local THEME = ','local GOAL = Config.Hud.Goal\nlocal THEME = ')});
E(C+'QuestController.luau',s=>{s=R(s,'hudButton:SetDot(ready > 0)','hudButton:SetBadge(ready)\n	refreshGoal()');s=R(s,'local Menu = require','local Goal = require(script.Parent.Parent.UI.Goal)\nlocal Menu = require');
 s=R(s,'local THEME = ','local GOAL = Config.Hud.Goal\nlocal PLACES = Config.Hud.QuestPlaces\nlocal THEME = ');s=R(s,/(local Panel = )/,'local GuideController = require(script.Parent.GuideController)\nlocal Panel = ');
 return R(s,'local function refresh()\n',`-- The goal pill: a finished quest to collect, else the one nearest its end.
local function refreshGoal()
	local best: Types.QuestDef? = nil
	local bestShare, bestProgress = -1, 0
	local ready: Types.QuestDef? = nil
	for _, column in { daily, weekly } do
		for _, entry in column.list do
			local def = Quests.find(column.pool, entry.id)
			if def == nil or entry.claimed then
				continue
			end
			if Quests.canClaim(column.pool, entry) then
				ready = ready or def
			elseif entry.progress / def.target > bestShare then
				best, bestShare, bestProgress = def, entry.progress / def.target, entry.progress
			end
		end
	end
	local done, open = ready, best
	Goal.set(
		"QuestReady",
		if done
			then {
				icon = "quest",
				text = string.format(GOAL.QuestReadyText, done.reward.text),
				done = true,
				onClick = function()
					panel:Toggle()
				end,
			}
			else nil
	)
	Goal.set(
		"Quest",
		if open
			then {
				icon = "quest",
				text = string.format(
					GOAL.QuestText,
					open.text,
					Format.abbreviate(math.floor(bestProgress)),
					Format.abbreviate(open.target)
				),
				progress = bestShare,
				onClick = function()
					local place = PLACES[open.type]
					if place then
						GuideController.go(place)
					else
						panel:Toggle()
					end
				end,
			}
			else nil
	)
end

local function refresh()
`)});
// ---- offer
E(C+'OfferController.luau',s=>{s=R(s,'local starterButton: Button.Button','local starterEntry: Menu.Entry');s=R(s,/	starterButton = Button\.new\(\{[\s\S]*?starterButton\.Instance\.Visible = false\n/,'	starterEntry = Menu.button("Offer", function()\n		show("Starter")\n	end)\n	starterEntry:SetVisible(false)\n');
 s=R(s,/	starterButton\.Instance\.Visible = left > 0\n[^\n]*\n/,'	starterEntry:SetVisible(left > 0)\n');s=s.replace('local SECONDS_PER_HOUR = 3600\n','');return R(s,/(local Button = require[^\n]*\n)/,m=>m+'local Menu = require(script.Parent.Parent.UI.Menu)\n')});
// ---- event label -> goal
E(C+'EventController.luau',s=>{const a=s.indexOf('local function refreshLabel()'),b=s.indexOf('local function build()');
 s=s.slice(0,a)+`-- A running event shows in the goal pill; the next one is in the menu.
local function refreshGoal()
	local id = ReplicatedStorage:GetAttribute(EVENTS.IdAttribute)
	local def = if typeof(id) == "string" then EVENTS.Events[id] else nil
	local endsAt = ReplicatedStorage:GetAttribute(EVENTS.EndsAtAttribute)
	if def and typeof(endsAt) == "number" then
		local left = clockText(endsAt - Workspace:GetServerTimeNow())
		Goal.set(
			"Event",
			{ icon = "star", text = string.format(HUD.LiveText, def.displayName, left) }
		)
	else
		Goal.set("Event", nil)
	end
end

`+s.slice(b);
 s=R(s,/\n	local gui = Instance\.new\("ScreenGui"\)[\s\S]*?	gui\.Parent = [^\n]*\n/,'');s=R(s,'refreshLabel()','refreshGoal()');return s.replace(/local label: TextLabel\n/,'')});
// ---- tutorial
E(C+'TutorialController.luau',s=>{s=R(s,/	local gui = Instance\.new\("ScreenGui"\)[\s\S]*?	label\.Parent = gui\n\n/,'');s=R(s,'	gui.Parent = player:WaitForChild("PlayerGui")\n','');
 s=R(s,'	label.Visible = text ~= nil\n	if text then\n		label.Text = text\n	end\n',`	local hinting = hintOwner ~= nil and os.clock() < hintUntil
	Goal.set("StealHint", if text and hinting then { icon = "bell", text = text } else nil)
	Goal.set(
		"Tutorial",
		if text and not hinting
			then { icon = "star", text = text, progress = step / #STEPS }
			else nil
	)
	showing = text ~= nil
`);s=R(s,'local label: TextLabel\n','local showing = false\n');return R(s,'or label.Visible then','or showing then')});
// ---- cash
E(C+'CashController.luau',s=>{const a=s.indexOf('local function buildCounter()'),b=s.indexOf('-- Counts to the new amount;');
 s=s.slice(0,a)+`-- The pill at the top left: your cash and what it grows by. Opens the Shop.
local function buildCounter()
	local gui = Kit.gui("CashCounter", PILL.Order)
	local holder = Kit.frame(gui, PILL.Size)
	HudScale.attach(holder, PILL.PhoneScale)
	holder.Position = UDim2.fromOffset(HUD.Margin, PILL.Top)
	local pill = Kit.button(holder, UDim2.fromScale(1, 1), COLORS.Card)
	pill.Name = "Cash"
	scale = Instance.new("UIScale")
	scale.Parent = pill
	Icon.new("cash", UDim2.fromOffset(34, 34), pill).Position = UDim2.fromOffset(8, 5)
	amountLabel = Kit.label(
		pill,
		UDim2.fromOffset(48, 9),
		UDim2.new(1, -118, 0, 26),
		22,
		COLORS.Ink,
		HUD.TitleFont
	)
	rateLabel = Kit.label(
		pill,
		UDim2.new(1, -68, 0, 13),
		UDim2.fromOffset(56, 18),
		15,
		COLORS.MintDeep
	)
	rateLabel.TextXAlignment = Enum.TextXAlignment.Right
	-- Until the profile loads and the attributes arrive: never a false $0.
	amountLabel.Text = INCOME.LoadingText
	pill.Activated:Connect(function()
		UiSound.play(Config.UiTheme.Sounds.Click)
		Menu.open("Shop")
	end)

	shown = Instance.new("NumberValue")
	shown.Changed:Connect(function(value: number)
		amountLabel.Text = \`\${Format.abbreviate(value)}\`
	end)
	gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

`+s.slice(b);
 s=R(s,'amountLabel.TextColor3 = INCOME.GainColor','amountLabel.TextColor3 = COLORS.MintDeep');s=R(s,'{ TextColor3 = INCOME.CashColor }','{ TextColor3 = COLORS.Ink }');s=R(s,'rateLabel.Text = `${','rateLabel.Text = `+{');
 s=R(s,'local INCOME = Config.Income\n','local INCOME = Config.Income\nlocal HUD = Config.Hud\nlocal PILL = HUD.Cash\nlocal COLORS = HUD.Colors\n');
 return R(s,/(local Trove = require[^\n]*\n)/,m=>m+['HudScale','Icon','Kit','Menu','UiSound'].map(x=>`local ${x} = require(script.Parent.Parent.UI.${x})\n`).join(''))});
// ---- shop
E(C+'ShopController.luau',s=>{
 s=R(s,/	local gui = Instance\.new\("ScreenGui"\)\n	gui\.Name = "Shop"[\s\S]*?	balanceLabel\.Parent = panel\n/,`	panel = Panel.new({ Name = "Shop", Title = SHOP.Title, Size = SHOP.PanelSize })
	local content = panel.Content

	balanceLabel = Instance.new("TextLabel")
	balanceLabel.BackgroundTransparency = 1
	balanceLabel.Size = UDim2.new(1, -6, 0, SHOP.BalanceHeight)
	balanceLabel.Font = Enum.Font.FredokaOne
	balanceLabel.TextColor3 = SHOP.MutedColor
	balanceLabel.TextSize = SHOP.BodyTextSize
	balanceLabel.TextXAlignment = Enum.TextXAlignment.Right
	balanceLabel.Parent = content
`);
 s=R(s,'	tabList.Position = UDim2.fromOffset(8, 8)\n	tabList.Size = UDim2.new(SHOP.TabWidth, -8, 1, -16)\n	tabList.Parent = panel','	tabList.Size = UDim2.new(SHOP.TabWidth, -10, 1, 0)\n	tabList.Parent = content');
 s=R(s,'UDim2.new(SHOP.TabWidth, 0, 0, 52)','UDim2.new(SHOP.TabWidth, 0, 0, SHOP.BalanceHeight + 6)');s=R(s,'UDim2.new(1 - SHOP.TabWidth, -8, 1, -60)','UDim2.new(1 - SHOP.TabWidth, 0, 1, -SHOP.BalanceHeight - 6)');
 s=R(s,'	grid.Parent = panel\n','	grid.Parent = content\n');s=R(s,'	emptyLabel.Parent = panel\n','	emptyLabel.Parent = content\n');
 s=R(s,/	openButton\.Activated:Connect[\s\S]*?	gui\.Parent = [^\n]*\n/,'	Menu.button("Shop", function()\n		panel:Toggle()\n	end)\n	panel.Opened:Connect(refreshCards)\n');
 s=R(s,/local function setOpen\([\s\S]*?(?=local function build\(\))/,'');s=R(s,/-- The shop as other panels see it[^\n]*\nlocal window[^\n]*\n\n/,'');
 s=R(s,'local panel: Frame\nlocal panelScale: UIScale\n','local panel: Panel.Panel\n');s=R(s,'if not panel.Visible then','if not panel:IsOpen() then');
 s=R(s,'local TweenService = game:GetService("TweenService")\n','');s=R(s,'local Hotbar = require(script.Parent.Parent.UI.Hotbar)\n','local Icon = require(script.Parent.Parent.UI.Icon)\nlocal Menu = require(script.Parent.Parent.UI.Menu)\n');
 // icons instead of initials
 s=R(s,'	icon.Text = item.name:sub(1, 1):upper()\n	style(icon, previewColor(item, rarityColor))\n','	style(icon, previewColor(item, rarityColor):Lerp(SHOP.CardColor, SHOP.TileFade))\n	tileIcon(icon, Icon.forItem(item.id, item.category))\n');
 s=R(s,'	-- Placeholder icon: a rarity-coloured tile with the item\'s initial.\n','	-- A tile in the rarity colour with the item\'s icon.\n');
 s=R(s,'	icon.Text = "G"\n	style(icon, SHOP.GemsColor)\n','	style(icon, SHOP.GemsColor)\n	tileIcon(icon, "gem")\n');
 s=R(s,'	style(icon, FEED.HandleColors[foodId] or FEED.DefaultHandleColor)\n	icon.TextStrokeTransparency = 0.4\n','	style(\n		icon,\n		(FEED.HandleColors[foodId] or FEED.DefaultHandleColor):Lerp(SHOP.CardColor, SHOP.TileFade)\n	)\n');
 s=R(s,'local function quoteOf(',`-- The icon of an item, on its tile.
local function tileIcon(tile: TextLabel, name: string)
	tile.Text = ""
	local image = Icon.new(name, UDim2.fromScale(0.86, 0.86), tile)
	image.SizeConstraint = Enum.SizeConstraint.RelativeYY
	image.AnchorPoint = Vector2.new(0.5, 0.5)
	image.Position = UDim2.fromScale(0.5, 0.5)
end

local function quoteOf(`);return s});
E(K+'Shop.luau',s=>{s=R(s,/	-- HUD button, left[\s\S]*?ButtonText = "Shop",\n\n/,'	Title = "Shop",\n');s=R(s,/	PanelMaxSize[^\n]*\n/,'	BalanceHeight = 22,\n');s=R(s,/	DisplayOrder = 4,[\s\S]*?OpenFromScale = 0\.9,\n/,'	TileFade = 0.45, -- how far a card\'s tile colour fades into the card\n');s=R(s,'fromScale(0.62, 0.7)','fromScale(0.64, 0.8)');s=R(s,'Corner = UDim.new(0, 12)','Corner = UDim.new(0, 18)');
 const c={TabColor:[246,238,223],TabActiveColor:[255,214,121],CardColor:[246,238,223],TextColor:[37,68,77],MutedColor:[95,122,128],CashColor:[111,211,176],GemsColor:[195,176,242],RobuxColor:[143,208,238],DisabledColor:[230,222,205],OwnedColor:[255,236,190]};for(const k in c)s=R(s,new RegExp(`(\\b${k} = )Color3\\.fromRGB\\([^)]*\\)`),(m,a)=>a+rgb(...c[k]));return R(s,/	PanelColor[^\n]*\n/,'')});
// ---- card colours
const pal={CardColor:[246,238,223],CardReadyColor:[214,243,230],CardClaimedColor:[236,230,215],ClaimedColor:[214,243,230],TodayColor:[255,232,170],GlowColor:[255,214,121],TickColor:[47,154,117],BarBackColor:[230,220,200],BarColor:[111,211,176],RewardColor:[95,122,128],UnknownColor:[230,222,205],SelectedColor:[255,232,170],DotEmptyColor:[214,203,180],JobColor:[246,238,223],JobDoneColor:[214,243,230],JobFillColor:[255,214,121],LoseColor:[201,84,66],GainColor:[47,154,117],PassColor:[255,214,121],BoostColor:[143,208,238],UpgradeColor:[111,211,176],PointerColor:[255,157,138],WonColor:[47,154,117],GoodColor:[47,154,117],BadColor:[201,84,66],CashColor:[47,154,117]};
for(const f of ['Inventory','Gifts','LoginRewards','Quests','Index','RebirthFx','CreatureCard','Offline','Spin','Settings'])E(K+f+'.luau',s=>{for(const k in pal)s=s.replace(new RegExp(`(	${k} = )Color3\\.fromRGB\\([^)]*\\)`,'g'),(m,a)=>a+rgb(...pal[k]));return s});
E(K+'Spin.luau',s=>{const c=[[111,211,176],[143,208,238],[255,214,121],[255,157,138],[150,220,205],[195,176,242],[255,190,214],[255,196,140]];let i=0;return s.replace(/(	color = )Color3\.fromRGB\([^)]*\)/g,(m,a)=>i<8?a+rgb(...c[i++]):m)});
E(K+'Offers.luau',s=>{s=R(s,'Color = Color3.fromRGB(255, 244, 222)','Color = '+rgb(255,250,240));return s});
// ---- touch buttons etc
const kit="local Kit = require(script.Parent.Parent.UI.Kit)\n",hs="local HudScale = require(script.Parent.Parent.UI.HudScale)\n";
const addReq=(s,l)=>R(s,/(local Net = require[^\n]*\n)/,m=>m+l);
E(C+'DashController.luau',s=>{s=addReq(s,kit);s=R(s,'	button.BackgroundColor3 = if left > 0 then HUD.CoolingColor else HUD.ButtonColor\n	button.Text = if left > 0 then tostring(math.ceil(left)) else HUD.ButtonText\n','	button.Text = if left > 0 then tostring(math.ceil(left)) else ""\n	button.TextTransparency = 0\n	icon.ImageTransparency = if left > 0 then 0.75 else 0\n');s=R(s,'	button.Parent = gui\n','	icon = Kit.touch(button, "dash")\n	button.Parent = gui\n');return R(s,/(local button: TextButton\n)/,m=>m+'local icon: ImageLabel\n')});
E(K+'Dash.luau',s=>{s=s.replace(/		ButtonText[^\n]*\n/,'').replace(/		ButtonColor[^\n]*\n/,'').replace(/		CoolingColor[^\n]*\n/,'');return R(s,'UDim2.new(1, -190, 1, -110)','UDim2.new(1, -250, 1, -110)')});
E(C+'EatController.luau',s=>{s=addReq(s,hs+kit);s=R(s,'	button.Parent = gui\n','	Kit.touch(button, "eat")\n	button.Parent = gui\n');s=s.replace('	button.BackgroundColor3 = HUD.ButtonColor\n','').replace('	button.Text = HUD.ButtonText\n','	button.Text = ""\n');
 return R(s,/	hint = Instance\.new\("TextLabel"\)[\s\S]*?	hint\.Parent = gui\n/,`	hint = Kit.label(gui, UDim2.new(), HUD.HintSize, HUD.HintTextSize)
	hint.TextXAlignment = Enum.TextXAlignment.Center
	hint.BackgroundTransparency = 0
	hint.BackgroundColor3 = Config.Hud.Colors.Card
	hint.Text = HUD.Hint
	hint.Visible = false
	Kit.corner(hint)
	HudScale.dock(hint, HUD.HintAbove)
`)});
E(K+'Eat.luau',s=>{s=s.replace(/		ButtonText[^\n]*\n/,'').replace(/		ButtonColor[^\n]*\n/,'');return R(s,/		ButtonPosition = [^\n]*\n/,'		ButtonPosition = UDim2.new(1, -370, 1, -160),\n		HintSize = UDim2.fromOffset(230, 30),\n		HintTextSize = 15,\n		HintAbove = 34, -- px over the item bar\n')});
E(C+'FoodController.luau',s=>{s=addReq(s,kit);s=R(s,/	label = Instance\.new\("TextLabel"\)[\s\S]*?	label\.Parent = gui\n\n/,'');s=R(s,/	if tool == nil then\n		label\.Visible = false[\s\S]*?	label\.Visible = true\n/,'');s=R(s,'local label: TextLabel\n','');
 s=R(s,'	throwButton.BackgroundColor3 = BUTTON.Color\n','');s=R(s,'	throwButton.Text = BUTTON.Text\n	throwButton.TextColor3 = HUD.TextColor\n','	throwButton.Text = ""\n');s=R(s,'	throwButton.Parent = gui\n','	throwIcon = Kit.touch(throwButton, "taco")\n	throwButton.BackgroundColor3 = Config.Hud.Colors.Butter\n	throwButton.Parent = gui\n');s=R(s,'local throwButton: TextButton\n','local throwButton: TextButton\nlocal throwIcon: ImageLabel\n');s=s.replace('local HUD = FEED.Hud\n','');
 return R(s,'		and UserInputService.PreferredInput == Enum.PreferredInput.Touch\n','		and UserInputService.PreferredInput == Enum.PreferredInput.Touch\n	local food = if tool then tool:GetAttribute(FEED.ToolFoodAttribute) else nil\n	if typeof(food) == "string" then\n		Icon.set(throwIcon, Icon.forItem(food, "Food"))\n	end\n').replace(kit,'local Icon = require(script.Parent.Parent.UI.Icon)\n'+kit)});
E(K+'Feed.luau',s=>{s=s.replace(/		Text = "THROW",\n/,'').replace(/(ThrowButton = \{[\s\S]*?)		Color = [^\n]*\n/,'$1');s=R(s,'UDim2.new(1, -190, 1, -200), -- above the Dash button','UDim2.new(1, -250, 1, -240), -- above the Dash button');return R(s,/	Hud = \{\n		Bottom = 150[\s\S]*?\n	\},\n/,'')});
E(C+'JetpackController.luau',s=>{s=addReq(s,hs+kit);s=R(s,'barBack.Visible = tier > 0','barBack.Visible = tier > 0 and fuel < 1');s=R(s,'	barBack.Position = HUD.Position\n','');s=R(s,'	barBack.BackgroundTransparency = 0.2\n','');s=R(s,'	barBack.Parent = gui\n','	HudScale.dock(barBack, HUD.Above)\n	barBack.Parent = gui\n');s=R(s,'	touchButton.Text = HUD.ButtonText\n','	touchButton.Text = ""\n');s=s.replace('	touchButton.BackgroundColor3 = HUD.ButtonColor\n','');return R(s,'	touchButton.Parent = gui\n','	Kit.touch(touchButton, "jet")\n	touchButton.Parent = gui\n')});
E(K+'Jetpack.luau',s=>{s=R(s,'		Position = UDim2.new(0.5, 0, 1, -130),','		Above = 20, -- px over the item bar');s=R(s,'fromOffset(200, 14)','fromOffset(180, 10)');s=s.replace(/		ButtonText[^\n]*\n/,'').replace(/		ButtonColor[^\n]*\n/,'');s=R(s,'BackColor = Color3.fromRGB(60, 40, 90)','BackColor = '+rgb(255,250,240));s=R(s,'FuelColor = Color3.fromRGB(255, 170, 60)','FuelColor = '+rgb(255,184,120));s=R(s,'LowColor = Color3.fromRGB(255, 80, 80)','LowColor = '+rgb(255,120,100));return R(s,'ButtonPosition = UDim2.fromScale(0.86, 0.55)','ButtonPosition = UDim2.new(1, -110, 1, -290)')});
for(const f of ['ChargeHud','DrawHud'])E('client/Weapons/'+f+'.luau',s=>{s=R(s,'	back.Position = HUD.Position\n','');s=R(s,'	back.BackgroundTransparency = 0.25\n','');s=R(s,'	back.Parent = gui\n','	HudScale.dock(back, HUD.Above)\n	back.Parent = gui\n');return R(s,/(local Config = require[^\n]*\n)/,m=>m+hs.replace('script.Parent.Parent','script.Parent.Parent'))});
E('client/Weapons/ChargeHud.luau',s=>{s=R(s,'		fill.BackgroundColor3 = color\n','		back.Visible = fraction < 1 -- a full tank needs no bar\n		fill.BackgroundColor3 = color\n');return R(s,'			running:Play()\n','			running.Completed:Once(function(state: Enum.PlaybackState)\n				if state == Enum.PlaybackState.Completed then\n					back.Visible = false\n				end\n			end)\n			running:Play()\n')});
E('client/Weapons/Crosshair.luau',s=>{s=R(s,/(local Config = require[^\n]*\n)/,m=>m+kit);s=R(s,'	button.BackgroundColor3 = BUTTON.Color\n','');s=R(s,'	button.Text = BUTTON.Text\n','	button.Text = ""\n');return R(s,'	button.Parent = gui\n','	Kit.touch(button, "fire")\n	button.BackgroundColor3 = Config.Hud.Colors.Butter\n	button.Parent = gui\n')});
E(K+'Weapons.luau',s=>{s=s.replace(/		Position = UDim2\.new\(0\.5, 0, 1, -90\),[^\n]*\n/g,'		Above = 8, -- px over the item bar\n').replace(/Size = UDim2\.fromOffset\(200, 16\)/g,'Size = UDim2.fromOffset(180, 10)').replace(/Back = Color3\.fromRGB\(60, 40, 90\)/g,'Back = '+rgb(255,250,240));s=R(s,'Fill = Color3.fromRGB(120, 200, 255)','Fill = '+rgb(143,208,238));s=R(s,'Fill = Color3.fromRGB(80, 245, 100)','Fill = '+rgb(111,211,176));s=R(s,'Refill = Color3.fromRGB(255, 120, 90)','Refill = '+rgb(255,157,138));s=R(s,'		Text = "FIRE",\n','');s=R(s,'		Color = Color3.fromRGB(255, 90, 120),\n','');return R(s,'UDim2.new(1, -330, 1, -180)','UDim2.new(1, -250, 1, -240)')});
E(K+'Drop.luau',s=>R(s,'ButtonColor = Color3.fromRGB(34, 53, 90)','ButtonColor = '+rgb(255,250,240)));
E('client/Chute/DropInput.luau',s=>{s=R(s,'made.BackgroundTransparency = 0.3','made.BackgroundTransparency = Config.Hud.Touch.Transparency');return R(s,'made.TextColor3 = Color3.new(1, 1, 1)','made.TextColor3 = Config.Hud.Colors.Ink')});
E(C+'ItemController.luau',s=>{s=R(s,'	bar.Position = UDim2.new(0.5, 0, 1, -HATCH.BarBottom)\n','');s=R(s,'	bar.Parent = gui\n','	HudScale.dock(bar, HATCH.BarAbove)\n	bar.Parent = gui\n');return addReq(s,hs)});
E(K+'Hatch.luau',s=>{s=R(s,/	BarBottom = [^\n]*\n/,'	BarAbove = 70, -- px over the item bar (clear of the bars and the eat hint)\n');return R(s,'SlotColor = Color3.fromRGB(60, 40, 90)','SlotColor = '+rgb(255,250,240))});
// ---- boss
E(C+'BossController.luau',s=>{s=R(s,'	holder.Position = HUD.Position\n','	HudScale.attach(holder, HUD.PhoneScale)\n	HudScale.observe(function(_compact: boolean, scale: number)\n		holder.Position = UDim2.new(0.5, 0, 0, HUD.Top * scale)\n	end)\n');s=R(s,'	title.ZIndex = 2\n','	title.ZIndex = 2\n	title.TextColor3 = HUD.TitleColor\n	title.TextStrokeTransparency = 1\n');return addReq(s,hs)});
E(K+'Boss.luau',s=>{s=R(s,'		Position = UDim2.new(0.5, 0, 0, 8),','		Top = 68, -- px, under the goal pill\n		PhoneScale = 0.75,\n		TitleColor = '+rgb(37,68,77)+',');s=R(s,'BackColor = Color3.fromRGB(50, 30, 60)','BackColor = '+rgb(255,250,240));return R(s,'FillColor = Color3.fromRGB(255, 120, 60)','FillColor = '+rgb(255,184,120))});
// ---- pop messages
E(C+'PopController.luau',s=>{s=R(s,'	banner = label(messageGui, "Banner", 0.12, 0.05)\n	toast = label(messageGui, "Toast", 0.19, 0.045)\n','	banner = message(messageGui, "Banner", MESSAGES.BannerY)\n	toast = message(messageGui, "Toast", MESSAGES.ToastY)\n');
 s=R(s,'	banner.TextColor3 = color or rarity.color\n','	fitMessage(banner)\n	local ring = banner:FindFirstChildOfClass("UIStroke")\n	if ring then\n		ring.Color = color or rarity.color\n	end\n');s=R(s,'	toast.Text = payload.text\n','	toast.Text = payload.text\n	fitMessage(toast)\n');
 s=R(s,'local function screen(',`-- A cream pill that is as wide as its text.
local function message(parent: Instance, name: string, position: number): TextLabel
	local made = Kit.label(
		parent,
		UDim2.fromScale(0.5, position),
		UDim2.new(),
		MESSAGES.TextSize,
		Config.Hud.Colors.Ink,
		Config.Hud.TitleFont
	)
	made.Name = name
	made.AnchorPoint = Vector2.new(0.5, 0)
	made.TextXAlignment = Enum.TextXAlignment.Center
	made.BackgroundTransparency = 0
	made.BackgroundColor3 = Config.Hud.Colors.Card
	Kit.corner(made)
	local ring = Instance.new("UIStroke")
	ring.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	ring.Color = Config.Hud.Colors.Track
	ring.Thickness = MESSAGES.Ring
	ring.Parent = made
	local padding = Instance.new("UIPadding")
	padding.PaddingTop, padding.PaddingBottom = UDim.new(0.18, 0), UDim.new(0.18, 0)
	padding.PaddingLeft, padding.PaddingRight = UDim.new(0, 18), UDim.new(0, 18)
	padding.Parent = made
	HudScale.attach(made)
	return made
end

local function fitMessage(made: TextLabel)
	local width =
		TextService:GetTextSize(made.Text, MESSAGES.TextSize, made.Font, Vector2.new(10_000, 100)).X
	made.Size = UDim2.fromOffset(math.min(width + 44, MESSAGES.MaxWidth), MESSAGES.Height)
end

local function screen(`);
 s=R(s,'local PopController = {}','local MESSAGES = FX.Messages\n\nlocal PopController = {}');s=R(s,'local TweenService = game','local TextService = game:GetService("TextService")\nlocal TweenService = game');return R(s,/(local Net = require[^\n]*\n)/,m=>m+hs+kit)});
