local a local b,c,d,e,f,g,h,i,j,k,l,m,n,o,p,q,r,s,t,u={function()local b,c,d=a(1)local e return(function(...)local f,g=
d(c.Types),{}::Types.Iris local h:f.Internal=d(c.Internal)(g)g.Disabled=false g.Args={}g.Events={}function g.Init(i:
BasePlayerGui|GuiBase2d?,j:(RBXScriptSignal|(()->number)|false)?,k:boolean):f.Iris assert(h._shutdown==false,
'Iris.Init() cannot be called once shutdown.')assert(h._started==false or k==true,'Iris.Init() can only be called once.'
)if h._started then return g end if i==nil then i=game:GetService'Players'.LocalPlayer:WaitForChild'PlayerGui'end if j==
nil then j=game:GetService'RunService'.Heartbeat end h.parentInstance=i::BasePlayerGui|GuiBase2d h._started=true h.
_generateRootInstance()h._generateSelectionImageObject()for l,m in h._initFunctions do m()end task.spawn(function()if
typeof(j)=='function'then while h._started do local l=j()h._cycle(l)end elseif j~=nil and j~=false then h.
_eventConnection=j:Connect(function(...)h._cycle(...)end)end end)return g end function g.Shutdown()h._started=false h.
_shutdown=true if h._eventConnection then h._eventConnection:Disconnect()end h._eventConnection=nil if h._rootWidget
then if h._rootWidget.Instance then h._widgets.Root.Discard(h._rootWidget)end h._rootInstance=nil end if h.
SelectionImageObject then h.SelectionImageObject:Destroy()end for i,j in h._connections do j:Disconnect()end end
function g.Connect(i,j:()->()):()->()if h._started==false then warn
[[Iris:Connect() was called before calling Iris.Init(); always initialise Iris first.]]end local k=#h.
_connectedFunctions+1 h._connectedFunctions[k]=j return function()h._connectedFunctions[k]=nil end end function g.Append
(i:GuiObject)local j,k:GuiObject=(h._GetParentWidget())if h._config.Parent then k=h._config.Parent::any else k=h.
_widgets[j.type].ChildAdded(j,{type='userInstance'}::f.Widget)end i.Parent=k end function g.End()if h._stackIndex==1
then error('Too many calls to Iris.End().',2)end h._IDStack[h._stackIndex]=nil h._stackIndex-=1 end function g.
ForceRefresh()h._globalRefreshRequested=true end function g.UpdateGlobalConfig(i:{[string]:any})for j,k in i do h.
_rootConfig[j]=k end g.ForceRefresh()end function g.PushConfig(i:{[string]:any})local j=g.State(-1)if j.value==-1 then j
:set(i)else if h._deepCompare(j:get(),i)==false then j:set(i)h._refreshStack[h._refreshLevel]=true h._refreshCounter+=1
end end h._refreshLevel+=1 h._config=setmetatable(i,{__index=h._config})::any end function g.PopConfig()h._refreshLevel
-=1 if h._refreshStack[h._refreshLevel]==true then h._refreshCounter-=1 h._refreshStack[h._refreshLevel]=nil end h.
_config=getmetatable(h._config::any).__index end g.TemplateConfig=d(c.config)g.UpdateGlobalConfig(g.TemplateConfig.
colorDark)g.UpdateGlobalConfig(g.TemplateConfig.sizeDefault)g.UpdateGlobalConfig(g.TemplateConfig.utilityDefault)h.
_globalRefreshRequested=false function g.PushId(i:f.ID)assert(typeof(i)=='string',
'The ID argument to Iris.PushId() to be a string.')h._newID=true table.insert(h._pushedIds,i)end function g.PopId()if#h.
_pushedIds==0 then return end table.remove(h._pushedIds)end function g.SetNextWidgetID(i:f.ID)h._nextWidgetId=i end
function g.State<T>(i:T)local j=h._getID(2)if h._states[j]then return h._states[j]end local k={ID=j,value=i,
lastChangeTick=g.Internal._cycleTick,ConnectedWidgets={},ConnectedFunctions={}}::f.State<T>setmetatable(k,h.StateClass)h
._states[j]=k return k end function g.WeakState<T>(i:T)local j=h._getID(2)if h._states[j]then if next(h._states[j].
ConnectedWidgets)==nil then h._states[j]=nil else return h._states[j]end end local k={ID=j,value=i,lastChangeTick=g.
Internal._cycleTick,ConnectedWidgets={},ConnectedFunctions={}}::f.State<T>setmetatable(k,h.StateClass)h._states[j]=k
return k end function g.VariableState<T>(i:T,j:(T)->())local k=h._getID(2)local l=h._states[k]if l then if i~=l.value
then l:set(i)end return l end local m={ID=k,value=i,lastChangeTick=g.Internal._cycleTick,ConnectedWidgets={},
ConnectedFunctions={}}::f.State<T>setmetatable(m,h.StateClass)h._states[k]=m m:onChange(j)return m end function g.
TableState<K,V>(i:{[K]:V},j:K,k:((newValue:V)->true?)?)local l,m=i[j],h._getID(2)local n=h._states[m]if n then if l~=n.
value then n:set(l)end return n end local o={ID=m,value=l,lastChangeTick=g.Internal._cycleTick,ConnectedWidgets={},
ConnectedFunctions={}}::f.State<V>setmetatable(o,h.StateClass)h._states[m]=o o:onChange(function()if k~=nil then if k(o.
value)then i[j]=o.value end else i[j]=o.value end end)return o end function g.ComputedState<T,U>(i:f.State<T>,j:(
firstValue:T)->U)local k=h._getID(2)if h._states[k]then return h._states[k]else local l={ID=k,value=j(i.value),
lastChangeTick=g.Internal._cycleTick,ConnectedWidgets={},ConnectedFunctions={}}::f.State<T>setmetatable(l,h.StateClass)h
._states[k]=l i:onChange(function(m:T)l:set(j(m))end)return l end end g.ShowDemoWindow=d(c.demoWindow)(g)d(c.widgets)(h)
d(c.API)(g)return g end)()end,function()local b,c,d=a(2)local e return(function(...)local f=d(c.Parent.Types)return
function(g:f.Iris)local function h(i)return function(j,k)return g.Internal._Insert(i,j,k)end end g.Window=h'Window'g.
SetFocusedWindow=g.Internal.SetFocusedWindow g.Tooltip=h'Tooltip'g.MenuBar=h'MenuBar'g.Menu=h'Menu'g.MenuItem=h
'MenuItem'g.MenuToggle=h'MenuToggle'g.Separator=h'Separator'g.Indent=h'Indent'g.SameLine=h'SameLine'g.Group=h'Group'g.
Text=h'Text'g.TextWrapped=function(i:f.WidgetArguments)i[2]=true return g.Internal._Insert('Text',i)end g.TextColored=
function(i:f.WidgetArguments)i[3]=i[2]i[2]=nil return g.Internal._Insert('Text',i)end g.SeparatorText=h'SeparatorText'g.
InputText=h'InputText'g.Button=h'Button'g.SmallButton=h'SmallButton'g.Checkbox=h'Checkbox'g.RadioButton=h'RadioButton'g.
Image=h'Image'g.ImageButton=h'ImageButton'g.Tree=h'Tree'g.CollapsingHeader=h'CollapsingHeader'g.TabBar=h'TabBar'g.Tab=h
'Tab'g.InputNum=h'InputNum'g.InputVector2=h'InputVector2'g.InputVector3=h'InputVector3'g.InputUDim=h'InputUDim'g.
InputUDim2=h'InputUDim2'g.InputRect=h'InputRect'g.DragNum=h'DragNum'g.DragVector2=h'DragVector2'g.DragVector3=h
'DragVector3'g.DragUDim=h'DragUDim'g.DragUDim2=h'DragUDim2'g.DragRect=h'DragRect'g.InputColor3=h'InputColor3'g.
InputColor4=h'InputColor4'g.SliderNum=h'SliderNum'g.SliderVector2=h'SliderVector2'g.SliderVector3=h'SliderVector3'g.
SliderUDim=h'SliderUDim'g.SliderUDim2=h'SliderUDim2'g.SliderRect=h'SliderRect'g.Selectable=h'Selectable'g.Combo=h'Combo'
g.ComboArray=function<T>(i:f.WidgetArguments,j:f.WidgetStates?,k:{T})local l if j==nil then l=g.State(k[1])else l=j end
local m=g.Internal._Insert('Combo',i,l)local n=m.state.index for o,p in k do g.Internal._Insert('Selectable',{p,p},{
index=n})end g.End()return m end g.ComboEnum=function(i:f.WidgetArguments,j:f.WidgetStates?,k:Enum)local l if j==nil
then l=g.State(k:GetEnumItems()[1])else l=j end local m=g.Internal._Insert('Combo',i,l)local n=m.state.index for o,p in
k:GetEnumItems()do g.Internal._Insert('Selectable',{p.Name,p},{index=n})end g.End()return m end g.InputEnum=g.ComboEnum
g.ProgressBar=h'ProgressBar'g.PlotLines=h'PlotLines'g.PlotHistogram=h'PlotHistogram'g.Table=h'Table'g.NextColumn=
function()local i=g.Internal._GetParentWidget()::f.Table assert(i~=nil,
[[Iris.NextColumn() can only called when directly within a table.]])local j=i._columnIndex if j==i.arguments.NumColumns
then i._columnIndex=1 i._rowIndex+=1 else i._columnIndex+=1 end return i._columnIndex end g.NextRow=function()local i=g.
Internal._GetParentWidget()::f.Table assert(i~=nil,[[Iris.NextRow() can only called when directly within a table.]])i.
_columnIndex=1 i._rowIndex+=1 return i._rowIndex end g.SetColumnIndex=function(i:number)local j=g.Internal.
_GetParentWidget()::f.Table assert(j~=nil,[[Iris.SetColumnIndex() can only called when directly within a table.]])
assert((i>=1)and(i<=j.arguments.NumColumns),`The index must be between 1 and {j.arguments.NumColumns}, inclusive.`)j.
_columnIndex=i end g.SetRowIndex=function(i:number)local j=g.Internal._GetParentWidget()::f.Table assert(j~=nil,
[[Iris.SetRowIndex() can only called when directly within a table.]])assert(i>=1,
'The index must be greater or equal to 1.')j._rowIndex=i end g.NextHeaderColumn=function()local i=g.Internal.
_GetParentWidget()::f.Table assert(i~=nil,[[Iris.NextHeaderColumn() can only called when directly within a table.]])i.
_rowIndex=0 i._columnIndex=(i._columnIndex%i.arguments.NumColumns)+1 return i._columnIndex end g.SetHeaderColumnIndex=
function(i:number)local j=g.Internal._GetParentWidget()::f.Table assert(j~=nil,
[[Iris.SetHeaderColumnIndex() can only called when directly within a table.]])assert((i>=1)and(i<=j.arguments.NumColumns
),`The index must be between 1 and {j.arguments.NumColumns}, inclusive.`)j._rowIndex=0 j._columnIndex=i end g.
SetColumnWidth=function(i:number,j:number)local k=g.Internal._GetParentWidget()::f.Table assert(k~=nil,
[[Iris.SetColumnWidth() can only called when directly within a table.]])assert((i>=1)and(i<=k.arguments.NumColumns),`The index must be between 1 and {
k.arguments.NumColumns}, inclusive.`)local l=k.state.widths.value[i]k.state.widths.value[i]=j k.state.widths:set(k.state
.widths.value,j~=l)end end end)()end,function()local b,c,d=a(3)local e return(function(...)local f=d(c.Parent.Types)
return function(g:f.Iris):f.Internal local h={}::f.Internal h._version=' 2.5.1 'h._started=false h._shutdown=false h.
_cycleTick=0 h._deltaTime=0 h._globalRefreshRequested=false h._refreshCounter=0 h._refreshLevel=1 h._refreshStack=table.
create(16)h._widgets={}h._stackIndex=1 h._rootInstance=nil h._rootWidget={ID='R',type='Root',Instance=h._rootInstance,
ZIndex=0,ZOffset=0}h._lastWidget=h._rootWidget h._rootConfig={}h._config=h._rootConfig h._IDStack={'R'}h._usedIDs={}h.
_pushedIds={}h._newID=false h._nextWidgetId=nil h._states={}h._postCycleCallbacks={}h._connectedFunctions={}h.
_connections={}h._initFunctions={}h._fullErrorTracebacks=game:GetService'RunService':IsStudio()h._cycleCoroutine=
coroutine.create(function()while h._started do for i,j in h._connectedFunctions do debug.profilebegin'Iris/Connection'
local k,l:string=pcall(j)debug.profileend()if not k then h._stackIndex=1 coroutine.yield(false,l)end end coroutine.
yield(true)end end)local i={}i.__index=i function i.get<T>(j)return j.value end function i.set<T>(j,k:T,l:true?)if k==j.
value and l~=true then return j.value end j.value=k j.lastChangeTick=g.Internal._cycleTick for m,n:f.Widget in j.
ConnectedWidgets do if n.lastCycleTick~=-1 then h._widgets[n.type].UpdateState(n)end end for m,n in j.ConnectedFunctions
do n(k)end return j.value end function i.onChange<T>(j,k:(newValue:T)->())local l:number=#j.ConnectedFunctions+1 j.
ConnectedFunctions[l]=k return function()j.ConnectedFunctions[l]=nil end end function i.changed<T>(j)return j.
lastChangeTick+1==h._cycleTick end h.StateClass=i function h._cycle(j:number)if g.Disabled then return end h._rootWidget
.lastCycleTick=h._cycleTick if h._rootInstance==nil or h._rootInstance.Parent==nil then g.ForceRefresh()end for k,l in h
._lastVDOM do if l.lastCycleTick~=h._cycleTick and(l.lastCycleTick~=-1)then h._DiscardWidget(l)end end setmetatable(h.
_lastVDOM,{__mode='kv'})h._lastVDOM=h._VDOM h._VDOM=h._generateEmptyVDOM()task.spawn(function()for k,l in h.
_postCycleCallbacks do l()end end)if h._globalRefreshRequested then h._generateSelectionImageObject()h.
_globalRefreshRequested=false for k,l in h._lastVDOM do h._DiscardWidget(l)end h._generateRootInstance()h._lastVDOM=h.
_generateEmptyVDOM()end h._cycleTick+=1 h._deltaTime=j table.clear(h._usedIDs)local k=(h.parentInstance:IsA'GuiBase2d'or
h.parentInstance:IsA'BasePlayerGui')if k==false then error'The Iris parent instance will not display any GUIs.'end if h.
_fullErrorTracebacks then for l,m in h._connectedFunctions do m()end else local l=coroutine.status(h._cycleCoroutine)if
l=='suspended'then local m,n,o=coroutine.resume(h._cycleCoroutine)if n==false then error(o,0)end elseif l=='running'then
error[[Iris cycleCoroutine took to long to yield. Connected functions should not yield.]]else error'unrecoverable state'
end end if h._stackIndex~=1 then h._stackIndex=1 error('Too few calls to Iris.End().',0)end if#h._pushedIds~=0 then
error('Too few calls to Iris.PopId().',0)end end function h._NoOp()end function h.WidgetConstructor(j:string,k:f.
WidgetClass)local l,m={All={Required={'Generate','Discard','Update','Args','Events','hasChildren','hasState'},Optional={
}},IfState={Required={'GenerateState','UpdateState'},Optional={}},IfChildren={Required={'ChildAdded'},Optional={
'ChildDiscarded'}}},{}::f.WidgetClass for n,o in l.All.Required do assert(k[o]~=nil,`field {o} is missing from widget {j
}, it is required for all widgets`)m[o]=k[o]end for n,o in l.All.Optional do if k[o]==nil then m[o]=h._NoOp else m[o]=k[
o]end end if k.hasState then for n,o in l.IfState.Required do assert(k[o]~=nil,`field {o} is missing from widget {j}, it is required for all widgets with state`
)m[o]=k[o]end for n,o in l.IfState.Optional do if k[o]==nil then m[o]=h._NoOp else m[o]=k[o]end end end if k.hasChildren
then for n,o in l.IfChildren.Required do assert(k[o]~=nil,`field {o} is missing from widget {j}, it is required for all widgets with children`
)m[o]=k[o]end for n,o in l.IfChildren.Optional do if k[o]==nil then m[o]=h._NoOp else m[o]=k[o]end end end h._widgets[j]
=m g.Args[j]=m.Args local n={}for o,p in m.Args do n[p]=o end m.ArgNames=n for o,p in m.Events do if g.Events[o]==nil
then g.Events[o]=function()return h._EventCall(h._lastWidget,o)end end end end function h._Insert(j:string,k:f.
WidgetArguments?,l:f.WidgetStates?)local m,n=h._getID(3),h._widgets[j]if h._VDOM[m]then return h._ContinueWidget(m,j)end
local o={}::f.Arguments if k~=nil then if type(k)~='table'then k={k}end for p,q in k do assert(p>0,`Widget Arguments must be a positive number, not {
p} of type {typeof(p)} for {q}.`)o[n.ArgNames[p] ]=q end end table.freeze(o)local p=h._lastVDOM[m]if p and j==p.type
then if h._refreshCounter>0 then h._DiscardWidget(p)p=nil end end local q=if p==nil then h._GenNewWidget(j,o,l,m)else p
local r=q.parentWidget if q.type~='Window'and q.type~='Tooltip'then if q.ZIndex~=r.ZOffset then r.ZUpdate=true end if r.
ZUpdate then q.ZIndex=r.ZOffset if q.Instance then q.Instance.ZIndex=q.ZIndex q.Instance.LayoutOrder=q.ZIndex end end
end if r.type=='Table'then local s=r::f.Table s._rowCycles[s._rowIndex]=h._cycleTick end if h._deepCompare(q.
providedArguments,o)==false then q.arguments=h._deepCopy(o)q.providedArguments=o n.Update(q)end q.lastCycleTick=h.
_cycleTick r.ZOffset+=1 if n.hasChildren then local s=q::f.ParentWidget s.ZOffset=0 s.ZUpdate=false h._stackIndex+=1 h.
_IDStack[h._stackIndex]=q.ID end h._VDOM[m]=q h._lastWidget=q return q end function h._GenNewWidget(j:string,k:f.
Arguments,l:f.WidgetStates?,m:f.ID)local n=h._IDStack[h._stackIndex]local o:f.ParentWidget,p,q=h._VDOM[n],h._widgets[j],
{}::f.Widget setmetatable(q,q)q.ID=m q.type=j q.parentWidget=o q.trackedEvents={}q.ZIndex=o.ZOffset q.Instance=p.
Generate(q)o=q.parentWidget if h._config.Parent then q.Instance.Parent=h._config.Parent else q.Instance.Parent=h.
_widgets[o.type].ChildAdded(o,q)end q.providedArguments=k q.arguments=h._deepCopy(k)p.Update(q)local r if p.hasState
then local s=q::f.StateWidget if l then for t,u in l do if not(type(u)=='table'and getmetatable(u::any)==h.StateClass)
then l[t]=h._widgetState(s,t,u)end l[t].lastChangeTick=h._cycleTick end s.state=l for t,u in l do u.ConnectedWidgets[s.
ID]=s end else s.state={}end p.GenerateState(s)p.UpdateState(s)s.stateMT={}setmetatable(s.state,s.stateMT)s.__index=s.
state r=s.stateMT else r=q end r.__index=function(s,t)return function()return h._EventCall(q,t)end end return q end
function h._ContinueWidget(j:f.ID,k:string)local l,m=h._widgets[k],h._VDOM[j]if l.hasChildren then h._stackIndex+=1 h.
_IDStack[h._stackIndex]=m.ID end h._lastWidget=m return m end function h._DiscardWidget(j:f.Widget)local k=j.
parentWidget if k then h._widgets[k.type].ChildDiscarded(k,j)end h._widgets[j.type].Discard(j)j.lastCycleTick=-1 end
function h._widgetState<T>(j:f.StateWidget,k:string,l:T)local m=j.ID..k if h._states[m]then h._states[m].
ConnectedWidgets[j.ID]=j h._states[m].lastChangeTick=h._cycleTick return h._states[m]else local n={ID=m,value=l,
lastChangeTick=h._cycleTick,ConnectedWidgets={[j.ID]=j},ConnectedFunctions={}}::f.State<T>setmetatable(n,h.StateClass)h.
_states[m]=n return n end end function h._EventCall(j:f.Widget,k:string)local l=h._widgets[j.type].Events local m=l[k]
assert(m~=nil,`widget {j.type} has no event of name {k}`)if j.trackedEvents[k]==nil then m.Init(j)j.trackedEvents[k]=
true end return m.Get(j)end function h._GetParentWidget():f.ParentWidget return h._VDOM[h._IDStack[h._stackIndex] ]end
function h._generateEmptyVDOM()return{R=h._rootWidget}end function h._generateRootInstance()h._rootInstance=h._widgets.
Root.Generate(h._widgets.Root)h._rootInstance.Parent=h.parentInstance h._rootWidget.Instance=h._rootInstance end
function h._generateSelectionImageObject()if h.SelectionImageObject then h.SelectionImageObject:Destroy()end local j=
Instance.new'Frame'j.Position=UDim2.fromOffset(-1,-1)j.Size=UDim2.new(1,2,1,2)j.BackgroundColor3=h._config.
SelectionImageObjectColor j.BackgroundTransparency=h._config.SelectionImageObjectTransparency j.BorderSizePixel=0 h.
_utility.UIStroke(j,1,h._config.SelectionImageObjectBorderColor,h._config.SelectionImageObjectBorderTransparency)h.
_utility.UICorner(j,2)h.SelectionImageObject=j end function h._getID(j:number)if h._nextWidgetId then local k=h.
_nextWidgetId h._nextWidgetId=nil return k end local k,l=1+(j or 1),''local m=debug.info(k,'l')while m~=-1 and m~=nil do
l..='+'..m k+=1 m=debug.info(k,'l')end local n=h._usedIDs[l]if n then h._usedIDs[l]+=1 n+=1 else h._usedIDs[l]=1 n=1 end
if#h._pushedIds==0 then return l..':'..n elseif h._newID then h._newID=false return l..'::'..table.concat(h._pushedIds,
'\\')else return l..':'..n..':'..table.concat(h._pushedIds,'\\')end end function h._deepCompare(j:{},k:{})for l,m in j
do local n=k[l]if type(m)=='table'then if n and type(n)=='table'then if h._deepCompare(m,n)==false then return false end
else return false end else if type(m)~=type(n)or m~=n then return false end end end return true end function h._deepCopy
(j:{}):{}local k:{}=table.clone(j)for l,m in j do if type(m)=='table'then k[l]=h._deepCopy(m)end end return k end h.
_lastVDOM=h._generateEmptyVDOM()h._VDOM=h._generateEmptyVDOM()g.Internal=h g._config=h._config return h end end)()end,
function()local b,c,d=a(4)local e return(function(...)local f=d(c.Parent.Types)export type ID=f.ID export type State<T>
=f.State<T>export type Widget=f.Widget export type Root=f.Root export type Window=f.Window export type Tooltip=f.Tooltip
export type MenuBar=f.MenuBar export type Menu=f.Menu export type MenuItem=f.MenuItem export type MenuToggle=f.
MenuToggle export type Separator=f.Separator export type Indent=f.Indent export type SameLine=f.SameLine export type
Group=f.Group export type Text=f.Text export type SeparatorText=f.SeparatorText export type Button=f.Button export type
Checkbox=f.Checkbox export type RadioButton=f.RadioButton export type Image=f.Image export type ImageButton=f.
ImageButton export type Tree=f.Tree export type CollapsingHeader=f.CollapsingHeader export type TabBar=f.TabBar export
type Tab=f.Tab export type Input<T> =f.Input<T>export type InputColor3=f.InputColor3 export type InputColor4=f.
InputColor4 export type InputEnum=f.InputEnum export type InputText=f.InputText export type Selectable=f.Selectable
export type Combo=f.Combo export type ProgressBar=f.ProgressBar export type PlotLines=f.PlotLines export type
PlotHistogram=f.PlotHistogram export type Table=f.Table export type Iris=f.Iris return{}end)()end,function()local b,c,d=
a(5)local e return(function(...)local f=d(c.Parent.WidgetTypes)export type ID=f.ID export type State<T> =f.State<T>
export type Hovered=f.Hovered export type Clicked=f.Clicked export type RightClicked=f.RightClicked export type
DoubleClicked=f.DoubleClicked export type CtrlClicked=f.CtrlClicked export type Active=f.Active export type Checked=f.
Checked export type Unchecked=f.Unchecked export type Opened=f.Opened export type Closed=f.Closed export type Collapsed=
f.Collapsed export type Uncollapsed=f.Uncollapsed export type Selected=f.Selected export type Unselected=f.Unselected
export type Changed=f.Changed export type NumberChanged=f.NumberChanged export type TextChanged=f.TextChanged export
type Widget=f.Widget export type ParentWidget=f.ParentWidget export type StateWidget=f.StateWidget export type Root=f.
Root export type Window=f.Window export type Tooltip=f.Tooltip export type MenuBar=f.MenuBar export type Menu=f.Menu
export type MenuItem=f.MenuItem export type MenuToggle=f.MenuToggle export type Separator=f.Separator export type Indent
=f.Indent export type SameLine=f.SameLine export type Group=f.Group export type Text=f.Text export type SeparatorText=f.
SeparatorText export type Button=f.Button export type Checkbox=f.Checkbox export type RadioButton=f.RadioButton export
type Image=f.Image export type ImageButton=f.ImageButton export type Tree=f.Tree export type CollapsingHeader=f.
CollapsingHeader export type TabBar=f.TabBar export type Tab=f.Tab export type Input<T> =f.Input<T>export type
InputColor3=f.InputColor3 export type InputColor4=f.InputColor4 export type InputEnum=f.InputEnum export type InputText=
f.InputText export type Selectable=f.Selectable export type Combo=f.Combo export type ProgressBar=f.ProgressBar export
type PlotLines=f.PlotLines export type PlotHistogram=f.PlotHistogram export type Table=f.Table export type InputDataType
=number|Vector2|Vector3|UDim|UDim2|Color3|Rect|{number}export type Argument=any export type Arguments={[string]:Argument
,Text:string,TextHint:string,TextOverlay:string,ReadOnly:boolean,MultiLine:boolean,Wrapped:boolean,Color:Color3,RichText
:boolean,Increment:InputDataType,Min:InputDataType,Max:InputDataType,Format:{string},UseFloats:boolean,UseHSV:boolean,
UseHex:boolean,Prefix:{string},BaseLine:number,Width:number,Height:number,VerticalAlignment:Enum.VerticalAlignment,
HorizontalAlignment:Enum.HorizontalAlignment,Index:any,Image:string,Size:UDim2,Rect:Rect,ScaleType:Enum.ScaleType,
TileSize:UDim2,SliceCenter:Rect,SliceScale:number,ResampleMode:Enum.ResamplerMode,SpanAvailWidth:boolean,NoIdent:boolean
,NoClick:boolean,NoButtons:boolean,NoButton:boolean,NoPreview:boolean,NumColumns:number,RowBg:boolean,BordersOuter:
boolean,BordersInner:boolean,Title:string,NoTitleBar:boolean,NoBackground:boolean,NoCollapse:boolean,NoClose:boolean,
NoMove:boolean,NoScrollbar:boolean,NoResize:boolean,NoMenu:boolean,KeyCode:Enum.KeyCode,ModifierKey:Enum.ModifierKey,
Disabled:boolean}export type States={[string]:State<any>,number:State<number>,color:State<Color3>,transparency:State<
number>,editingText:State<boolean>,index:State<any>,size:State<Vector2>,position:State<Vector2>,progress:State<number>,
scrollDistance:State<number>,isChecked:State<boolean>,isOpened:State<boolean>,isUncollapsed:State<boolean>}export type
Event={Init:(Widget)->(),Get:(Widget)->boolean}export type Events={[string]:Event}export type WidgetArguments={[number]:
Argument}export type WidgetStates={[string]:State<any>,number:State<number>?,color:State<Color3>?,transparency:State<
number>?,editingText:State<boolean>?,index:State<any>?,size:State<Vector2>?,position:State<Vector2>?,progress:State<
number>?,scrollDistance:State<number>?,values:State<number>?,isChecked:State<boolean>?,isOpened:State<boolean>?,
isUncollapsed:State<boolean>?}export type WidgetClass={Generate:(thisWidget:Widget)->GuiObject,Discard:(thisWidget:
Widget)->(),Update:(thisWidget:Widget,...any)->(),Args:{[string]:number},Events:Events,hasChildren:boolean,hasState:
boolean,ArgNames:{[number]:string},GenerateState:(thisWidget:Widget)->(),UpdateState:(thisWidget:Widget)->(),ChildAdded:
(thisWidget:Widget,thisChild:Widget)->GuiObject,ChildDiscarded:(thisWidget:Widget,thisChild:Widget)->()}export type
Internal={_version:string,_started:boolean,_shutdown:boolean,_cycleTick:number,_deltaTime:number,_eventConnection:
RBXScriptConnection?,_globalRefreshRequested:boolean,_refreshCounter:number,_refreshLevel:number,_refreshStack:{boolean}
,_widgets:{[string]:WidgetClass},_widgetCount:number,_stackIndex:number,_rootInstance:GuiObject?,_rootWidget:
ParentWidget,_lastWidget:Widget,SelectionImageObject:Frame,parentInstance:BasePlayerGui|GuiBase2d,_utility:WidgetUtility
,_rootConfig:Config,_config:Config,_IDStack:{ID},_usedIDs:{[ID]:number},_newID:boolean,_pushedIds:{ID},_nextWidgetId:ID?
,_lastVDOM:{[ID]:Widget},_VDOM:{[ID]:Widget},_states:{[ID]:State<any>},_postCycleCallbacks:{()->()},_connectedFunctions:
{()->()},_connections:{RBXScriptConnection},_initFunctions:{()->()},_cycleCoroutine:thread?,StateClass:{__index:any,get:
<T>(self:State<T>)->any,set:<T>(self:State<T>,newValue:any)->any,onChange:<T>(self:State<T>,callback:(newValue:any)->()
)->()},_cycle:(deltaTime:number)->(),_NoOp:()->(),WidgetConstructor:(type:string,widgetClass:WidgetClass)->(),_Insert:(
widgetType:string,arguments:WidgetArguments?,states:WidgetStates?)->Widget,_GenNewWidget:(widgetType:string,arguments:
Arguments,states:WidgetStates?,ID:ID)->Widget,_ContinueWidget:(ID:ID,widgetType:string)->Widget,_DiscardWidget:(
widgetToDiscard:Widget)->(),_widgetState:(thisWidget:Widget,stateName:string,initialValue:any)->State<any>,_EventCall:(
thisWidget:Widget,eventName:string)->boolean,_GetParentWidget:()->ParentWidget,SetFocusedWindow:(thisWidget:f.Window?)->
(),_generateEmptyVDOM:()->{[ID]:Widget},_generateRootInstance:()->(),_generateSelectionImageObject:()->(),_getID:(
levelsToIgnore:number)->ID,_deepCompare:(t1:{},t2:{})->boolean,_deepCopy:(t:{})->{}}export type WidgetUtility={
GuiService:GuiService,RunService:RunService,TextService:TextService,UserInputService:UserInputService,
ContextActionService:ContextActionService,getTime:()->number,getMouseLocation:()->Vector2,ICONS:{BLANK_SQUARE:string,
RIGHT_POINTING_TRIANGLE:string,DOWN_POINTING_TRIANGLE:string,MULTIPLICATION_SIGN:string,BOTTOM_RIGHT_CORNER:string,
CHECKMARK:string,BORDER:string,ALPHA_BACKGROUND_TEXTURE:string,UNKNOWN_TEXTURE:string},GuiOffset:Vector2,MouseOffset:
Vector2,findBestWindowPosForPopup:(refPos:Vector2,size:Vector2,outerMin:Vector2,outerMax:Vector2)->Vector2,
getScreenSizeForWindow:(thisWidget:Widget)->Vector2,isPosInsideRect:(pos:Vector2,rectMin:Vector2,rectMax:Vector2)->
boolean,extend:(superClass:WidgetClass,{[any]:any})->WidgetClass,discardState:(thisWidget:Widget)->(),UIPadding:(Parent:
GuiObject,PxPadding:Vector2)->UIPadding,UIListLayout:(Parent:GuiObject,FillDirection:Enum.FillDirection,Padding:UDim)->
UIListLayout,UIStroke:(Parent:GuiObject,Thickness:number,Color:Color3,Transparency:number)->UIStroke,UICorner:(Parent:
GuiObject,PxRounding:number?)->UICorner,UISizeConstraint:(Parent:GuiObject,MinSize:Vector2?,MaxSize:Vector2?)->
UISizeConstraint,applyTextStyle:(thisInstance:TextLabel|TextButton|TextBox)->(),applyInteractionHighlights:(Property:
string,Button:GuiButton,Highlightee:GuiObject,Colors:{[string]:any})->(),applyInteractionHighlightsWithMultiHighlightee:
(Property:string,Button:GuiButton,Highlightees:{{GuiObject|{[string]:Color3|number}}})->(),applyFrameStyle:(thisInstance
:GuiObject,noPadding:boolean?,noCorner:boolean?)->(),applyButtonClick:(thisInstance:GuiButton,callback:()->())->(),
applyButtonDown:(thisInstance:GuiButton,callback:(x:number,y:number)->())->(),applyMouseEnter:(thisInstance:GuiObject,
callback:(x:number,y:number)->())->(),applyMouseMoved:(thisInstance:GuiObject,callback:(x:number,y:number)->())->(),
applyMouseLeave:(thisInstance:GuiObject,callback:(x:number,y:number)->())->(),applyInputBegan:(thisInstance:GuiObject,
callback:(input:InputObject)->())->(),applyInputEnded:(thisInstance:GuiObject,callback:(input:InputObject)->())->(),
registerEvent:(event:string,callback:(...any)->())->(),EVENTS:{hover:(pathToHovered:(thisWidget:Widget&Hovered)->
GuiObject)->Event,click:(pathToClicked:(thisWidget:Widget&Clicked)->GuiButton)->Event,rightClick:(pathToClicked:(
thisWidget:Widget&RightClicked)->GuiButton)->Event,doubleClick:(pathToClicked:(thisWidget:Widget&DoubleClicked)->
GuiButton)->Event,ctrlClick:(pathToClicked:(thisWidget:Widget&CtrlClicked)->GuiButton)->Event},abstractButton:
WidgetClass}export type Config={TextColor:Color3,TextTransparency:number,TextDisabledColor:Color3,
TextDisabledTransparency:number,BorderColor:Color3,BorderActiveColor:Color3,BorderTransparency:number,
BorderActiveTransparency:number,WindowBgColor:Color3,WindowBgTransparency:number,ScrollbarGrabColor:Color3,
ScrollbarGrabTransparency:number,PopupBgColor:Color3,PopupBgTransparency:number,TitleBgColor:Color3,TitleBgTransparency:
number,TitleBgActiveColor:Color3,TitleBgActiveTransparency:number,TitleBgCollapsedColor:Color3,
TitleBgCollapsedTransparency:number,MenubarBgColor:Color3,MenubarBgTransparency:number,FrameBgColor:Color3,
FrameBgTransparency:number,FrameBgHoveredColor:Color3,FrameBgHoveredTransparency:number,FrameBgActiveColor:Color3,
FrameBgActiveTransparency:number,ButtonColor:Color3,ButtonTransparency:number,ButtonHoveredColor:Color3,
ButtonHoveredTransparency:number,ButtonActiveColor:Color3,ButtonActiveTransparency:number,ImageColor:Color3,
ImageTransparency:number,SliderGrabColor:Color3,SliderGrabTransparency:number,SliderGrabActiveColor:Color3,
SliderGrabActiveTransparency:number,HeaderColor:Color3,HeaderTransparency:number,HeaderHoveredColor:Color3,
HeaderHoveredTransparency:number,HeaderActiveColor:Color3,HeaderActiveTransparency:number,TabColor:Color3,
TabTransparency:number,TabHoveredColor:Color3,TabHoveredTransparency:number,TabActiveColor:Color3,TabActiveTransparency:
number,SelectionImageObjectColor:Color3,SelectionImageObjectTransparency:number,SelectionImageObjectBorderColor:Color3,
SelectionImageObjectBorderTransparency:number,TableBorderStrongColor:Color3,TableBorderStrongTransparency:number,
TableBorderLightColor:Color3,TableBorderLightTransparency:number,TableRowBgColor:Color3,TableRowBgTransparency:number,
TableRowBgAltColor:Color3,TableRowBgAltTransparency:number,TableHeaderColor:Color3,TableHeaderTransparency:number,
NavWindowingHighlightColor:Color3,NavWindowingHighlightTransparency:number,NavWindowingDimBgColor:Color3,
NavWindowingDimBgTransparency:number,SeparatorColor:Color3,SeparatorTransparency:number,CheckMarkColor:Color3,
CheckMarkTransparency:number,PlotLinesColor:Color3,PlotLinesTransparency:number,PlotLinesHoveredColor:Color3,
PlotLinesHoveredTransparency:number,PlotHistogramColor:Color3,PlotHistogramTransparency:number,PlotHistogramHoveredColor
:Color3,PlotHistogramHoveredTransparency:number,ResizeGripColor:Color3,ResizeGripTransparency:number,
ResizeGripHoveredColor:Color3,ResizeGripHoveredTransparency:number,ResizeGripActiveColor:Color3,
ResizeGripActiveTransparency:number,HoverColor:Color3,HoverTransparency:number,ItemWidth:UDim,ContentWidth:UDim,
ContentHeight:UDim,WindowPadding:Vector2,WindowResizePadding:Vector2,FramePadding:Vector2,ItemSpacing:Vector2,
ItemInnerSpacing:Vector2,CellPadding:Vector2,DisplaySafeAreaPadding:Vector2,IndentSpacing:number,SeparatorTextPadding:
Vector2,TextFont:Font,TextSize:number,FrameBorderSize:number,FrameRounding:number,GrabRounding:number,WindowBorderSize:
number,WindowTitleAlign:Enum.LeftRight,PopupBorderSize:number,PopupRounding:number,ScrollbarSize:number,GrabMinSize:
number,SeparatorTextBorderSize:number,ImageBorderSize:number,UseScreenGUIs:boolean,IgnoreGuiInset:boolean,ScreenInsets:
Enum.ScreenInsets,Parent:BasePlayerGui,RichText:boolean,TextWrapped:boolean,DisplayOrderOffset:number,ZIndexOffset:
number,MouseDoubleClickTime:number,MouseDoubleClickMaxDist:number,MouseDragThreshold:number}type WidgetCall<W,A,S,E...>
=(arguments:A,states:S,E...)->W export type Iris={End:()->(),Window:WidgetCall<Window,WidgetArguments,WidgetStates?>,
Tooltip:WidgetCall<Tooltip,WidgetArguments,nil>,MenuBar:()->Widget,Menu:WidgetCall<Menu,WidgetArguments,WidgetStates?>,
MenuItem:WidgetCall<MenuItem,WidgetArguments,nil>,MenuToggle:WidgetCall<MenuToggle,WidgetArguments,WidgetStates?>,
Separator:()->Separator,Indent:(arguments:WidgetArguments?)->Indent,SameLine:(arguments:WidgetArguments?)->SameLine,
Group:()->Group,Text:WidgetCall<Text,WidgetArguments,nil>,TextWrapped:WidgetCall<Text,WidgetArguments,nil>,TextColored:
WidgetCall<Text,WidgetArguments,nil>,SeparatorText:WidgetCall<SeparatorText,WidgetArguments,nil>,InputText:WidgetCall<
InputText,WidgetArguments,WidgetStates?>,Button:WidgetCall<Button,WidgetArguments,nil>,SmallButton:WidgetCall<Button,
WidgetArguments,nil>,Checkbox:WidgetCall<Checkbox,WidgetArguments,WidgetStates?>,RadioButton:WidgetCall<RadioButton,
WidgetArguments,WidgetStates?>,Tree:WidgetCall<Tree,WidgetArguments,WidgetStates?>,CollapsingHeader:WidgetCall<
CollapsingHeader,WidgetArguments,WidgetStates?>,TabBar:WidgetCall<TabBar,WidgetArguments?,WidgetStates?>,Tab:WidgetCall<
Tab,WidgetArguments,WidgetStates?>,InputNum:WidgetCall<Input<number>,WidgetArguments,WidgetStates?>,InputVector2:
WidgetCall<Input<Vector2>,WidgetArguments,WidgetStates?>,InputVector3:WidgetCall<Input<Vector3>,WidgetArguments,
WidgetStates?>,InputUDim:WidgetCall<Input<UDim>,WidgetArguments,WidgetStates?>,InputUDim2:WidgetCall<Input<UDim2>,
WidgetArguments,WidgetStates?>,InputRect:WidgetCall<Input<Rect>,WidgetArguments,WidgetStates?>,InputColor3:WidgetCall<
InputColor3,WidgetArguments,WidgetStates?>,InputColor4:WidgetCall<InputColor4,WidgetArguments,WidgetStates?>,DragNum:
WidgetCall<Input<number>,WidgetArguments,WidgetStates?>,DragVector2:WidgetCall<Input<Vector2>,WidgetArguments,
WidgetStates?>,DragVector3:WidgetCall<Input<Vector3>,WidgetArguments,WidgetStates?>,DragUDim:WidgetCall<Input<UDim>,
WidgetArguments,WidgetStates?>,DragUDim2:WidgetCall<Input<UDim2>,WidgetArguments,WidgetStates?>,DragRect:WidgetCall<
Input<Rect>,WidgetArguments,WidgetStates?>,SliderNum:WidgetCall<Input<number>,WidgetArguments,WidgetStates?>,
SliderVector2:WidgetCall<Input<Vector2>,WidgetArguments,WidgetStates?>,SliderVector3:WidgetCall<Input<Vector3>,
WidgetArguments,WidgetStates?>,SliderUDim:WidgetCall<Input<UDim>,WidgetArguments,WidgetStates?>,SliderUDim2:WidgetCall<
Input<UDim2>,WidgetArguments,WidgetStates?>,SliderRect:WidgetCall<Input<Rect>,WidgetArguments,WidgetStates?>,Selectable:
WidgetCall<Selectable,WidgetArguments,WidgetStates?>,Combo:WidgetCall<Combo,WidgetArguments,WidgetStates?>,ComboArray:
WidgetCall<Combo,WidgetArguments,WidgetStates?,{any}>,ComboEnum:WidgetCall<Combo,WidgetArguments,WidgetStates?,Enum>,
InputEnum:WidgetCall<Combo,WidgetArguments,WidgetStates?,Enum>,ProgressBar:WidgetCall<ProgressBar,WidgetArguments,
WidgetStates?>,PlotLines:WidgetCall<PlotLines,WidgetArguments,WidgetStates?>,PlotHistogram:WidgetCall<PlotHistogram,
WidgetArguments,WidgetStates?>,Image:WidgetCall<Image,WidgetArguments,nil>,ImageButton:WidgetCall<ImageButton,
WidgetArguments,nil>,Table:WidgetCall<Table,WidgetArguments,WidgetStates?>,NextColumn:()->number,NextRow:()->number,
SetColumnIndex:(index:number)->(),SetRowIndex:(index:number)->(),NextHeaderColumn:()->number,SetHeaderColumnIndex:(index
:number)->(),SetColumnWidth:(index:number,width:number)->(),State:<T>(initialValue:T)->State<T>,WeakState:<T>(
initialValue:T)->T,VariableState:<T>(variable:T,callback:(T)->())->State<T>,TableState:<K,V>(tab:{[K]:V},key:K,callback:
((newValue:V)->true?)?)->State<V>,ComputedState:<T,U>(firstState:State<T>,onChangeCallback:(firstValue:T)->U)->State<U>,
Init:(parentInstance:BasePlayerGui|GuiBase2d?,eventConnection:(RBXScriptSignal|(()->number)|false)?,allowMultipleInits:
boolean)->Iris,Shutdown:()->(),Connect:(self:Iris,callback:()->())->()->(),Append:(userInstance:GuiObject)->(),
ForceRefresh:()->(),SetFocusedWindow:(thisWidget:Window?)->(),PushId:(ID:ID)->(),PopId:()->(),SetNextWidgetID:(ID:ID)->(
),UpdateGlobalConfig:(deltaStyle:{[string]:any})->(),PushConfig:(deltaStyle:{[string]:any})->(),PopConfig:()->(),
Internal:Internal,Disabled:boolean,Args:{[string]:{[string]:number}},Events:{[string]:()->boolean},TemplateConfig:{[
string]:Config},_config:Config,ShowDemoWindow:()->Window}return{}end)()end,function()local b,c,d=a(6)local e return(
function(...)export type ID=string export type State<T> ={ID:ID,value:T,lastChangeTick:number,ConnectedWidgets:{[ID]:
Widget},ConnectedFunctions:{(newValue:T)->()},get:(self:State<T>)->T,set:(self:State<T>,newValue:T,force:true?)->(),
onChange:(self:State<T>,funcToConnect:(newValue:T)->())->()->(),changed:(self:State<T>)->boolean}export type Widget={ID:
ID,type:string,lastCycleTick:number,trackedEvents:{},parentWidget:ParentWidget,arguments:{},providedArguments:{},
Instance:GuiObject,ZIndex:number}export type ParentWidget=Widget&{ChildContainer:GuiObject,ZOffset:number,ZUpdate:
boolean}export type StateWidget=Widget&{state:{[string]:State<any>}}export type Hovered={isHoveredEvent:boolean,hovered:
()->boolean}export type Clicked={lastClickedTick:number,clicked:()->boolean}export type RightClicked={
lastRightClickedTick:number,rightClicked:()->boolean}export type DoubleClicked={lastClickedTime:number,
lastClickedPosition:Vector2,lastDoubleClickedTick:number,doubleClicked:()->boolean}export type CtrlClicked={
lastCtrlClickedTick:number,ctrlClicked:()->boolean}export type Active={active:()->boolean}export type Checked={
lastCheckedTick:number,checked:()->boolean}export type Unchecked={lastUncheckedTick:number,unchecked:()->boolean}export
type Opened={lastOpenedTick:number,opened:()->boolean}export type Closed={lastClosedTick:number,closed:()->boolean}
export type Collapsed={lastCollapsedTick:number,collapsed:()->boolean}export type Uncollapsed={lastUncollapsedTick:
number,uncollapsed:()->boolean}export type Selected={lastSelectedTick:number,selected:()->boolean}export type Unselected
={lastUnselectedTick:number,unselected:()->boolean}export type Changed={lastChangedTick:number,changed:()->boolean}
export type NumberChanged={lastNumberChangedTick:number,numberChanged:()->boolean}export type TextChanged={
lastTextChangedTick:number,textChanged:()->boolean}export type Root=ParentWidget export type Window=ParentWidget&{
usesScreenGuis:boolean,arguments:{Title:string?,NoTitleBar:boolean?,NoBackground:boolean?,NoCollapse:boolean?,NoClose:
boolean?,NoMove:boolean?,NoScrollbar:boolean?,NoResize:boolean?,NoNav:boolean?,NoMenu:boolean?},state:{size:State<
Vector2>,position:State<Vector2>,isUncollapsed:State<boolean>,isOpened:State<boolean>,scrollDistance:State<number>}}&
Opened&Closed&Collapsed&Uncollapsed&Hovered export type Tooltip=Widget&{arguments:{Text:string}}export type MenuBar=
ParentWidget export type Menu=ParentWidget&{ButtonColors:{[string]:Color3|number},arguments:{Text:string?},state:{
isOpened:State<boolean>}}&Clicked&Opened&Closed&Hovered export type MenuItem=Widget&{arguments:{Text:string,KeyCode:Enum
.KeyCode?,ModifierKey:Enum.ModifierKey?}}&Clicked&Hovered export type MenuToggle=Widget&{arguments:{Text:string,KeyCode:
Enum.KeyCode?,ModifierKey:Enum.ModifierKey?},state:{isChecked:State<boolean>}}&Checked&Unchecked&Hovered export type
Separator=Widget export type Indent=ParentWidget&{arguments:{Width:number?}}export type SameLine=ParentWidget&{arguments
:{Width:number?,VerticalAlignment:Enum.VerticalAlignment?,HorizontalAlignment:Enum.HorizontalAlignment?}}export type
Group=ParentWidget export type Text=Widget&{arguments:{Text:string,Wrapped:boolean?,Color:Color3?,RichText:boolean?}}&
Hovered export type SeparatorText=Widget&{arguments:{Text:string}}&Hovered export type Button=Widget&{arguments:{Text:
string?,Size:UDim2?}}&Clicked&RightClicked&DoubleClicked&CtrlClicked&Hovered export type Checkbox=Widget&{arguments:{
Text:string?},state:{isChecked:State<boolean>}}&Unchecked&Checked&Hovered export type RadioButton=Widget&{arguments:{
Text:string?,Index:any},state:{index:State<any>},active:()->boolean}&Selected&Unselected&Active&Hovered export type
Image=Widget&{arguments:{Image:string,Size:UDim2,Rect:Rect?,ScaleType:Enum.ScaleType?,TileSize:UDim2?,SliceCenter:Rect?,
SliceScale:number?,ResampleMode:Enum.ResamplerMode?}}&Hovered export type ImageButton=Image&Clicked&RightClicked&
DoubleClicked&CtrlClicked export type Tree=CollapsingHeader&{arguments:{Text:string,SpanAvailWidth:boolean?,NoIndent:
boolean?,DefaultOpen:true?}}export type CollapsingHeader=ParentWidget&{arguments:{Text:string?,DefaultOpen:true?},state:
{isUncollapsed:State<boolean>}}&Collapsed&Uncollapsed&Hovered export type TabBar=ParentWidget&{Tabs:{Tab},state:{index:
State<number>}}export type Tab=ParentWidget&{parentWidget:TabBar,Index:number,ButtonColors:{[string]:Color3|number},
arguments:{Text:string,Hideable:boolean},state:{index:State<number>,isOpened:State<boolean>}}&Clicked&Opened&Selected&
Unselected&Active&Closed&Hovered export type Input<T> =Widget&{lastClickedTime:number,lastClickedPosition:Vector2,
arguments:{Text:string?,Increment:T,Min:T,Max:T,Format:{string},Prefix:{string},NoButtons:boolean?},state:{number:State<
T>,editingText:State<number>}}&NumberChanged&Hovered export type InputColor3=Input<{number}>&{arguments:{UseFloats:
boolean?,UseHSV:boolean?},state:{color:State<Color3>,editingText:State<boolean>}}&NumberChanged&Hovered export type
InputColor4=InputColor3&{state:{transparency:State<number>}}export type InputEnum=Input<number>&{state:{enumItem:State<
EnumItem>}}export type InputText=Widget&{arguments:{Text:string?,TextHint:string?,ReadOnly:boolean?,MultiLine:boolean?},
state:{text:State<string>}}&TextChanged&Hovered export type Selectable=Widget&{ButtonColors:{[string]:Color3|number},
arguments:{Text:string?,Index:any?,NoClick:boolean?},state:{index:State<any>}}&Selected&Unselected&Clicked&RightClicked&
DoubleClicked&CtrlClicked&Hovered export type Combo=ParentWidget&{arguments:{Text:string?,NoButton:boolean?,NoPreview:
boolean?},state:{index:State<any>,isOpened:State<boolean>},UIListLayout:UIListLayout}&Opened&Closed&Changed&Clicked&
Hovered export type ProgressBar=Widget&{arguments:{Text:string?,Format:string?},state:{progress:State<number>}}&Changed&
Hovered export type PlotLines=Widget&{Lines:{Frame},HoveredLine:Frame|false,Tooltip:TextLabel,arguments:{Text:string,
Height:number,Min:number,Max:number,TextOverlay:string},state:{values:State<{number}>,hovered:State<{number}?>}}&Hovered
export type PlotHistogram=Widget&{Blocks:{Frame},HoveredBlock:Frame|false,Tooltip:TextLabel,arguments:{Text:string,
Height:number,Min:number,Max:number,TextOverlay:string,BaseLine:number},state:{values:State<{number}>,hovered:State<
number?>}}&Hovered export type Table=ParentWidget&{_columnIndex:number,_rowIndex:number,_rowContainer:Frame,
_rowInstances:{Frame},_cellInstances:{{Frame}},_rowBorders:{Frame},_columnBorders:{GuiButton},_rowCycles:{number},
_widths:{UDim},_minWidths:{number},arguments:{NumColumns:number,Header:boolean,RowBackground:boolean,OuterBorders:
boolean,InnerBorders:boolean,Resizable:boolean,FixedWidth:boolean,ProportionalWidth:boolean,LimitTableWidth:boolean},
state:{widths:State<{number}>}}&Hovered return{}end)()end,function()local b,c,d=a(7)local e return(function(...)local f=
{colorDark={TextColor=Color3.fromRGB(255,255,255),TextTransparency=0,TextDisabledColor=Color3.fromRGB(128,128,128),
TextDisabledTransparency=0,BorderColor=Color3.fromRGB(110,110,125),BorderTransparency=0.5,BorderActiveColor=Color3.
fromRGB(160,160,175),BorderActiveTransparency=0.3,WindowBgColor=Color3.fromRGB(15,15,15),WindowBgTransparency=0.06,
PopupBgColor=Color3.fromRGB(20,20,20),PopupBgTransparency=0.06,ScrollbarGrabColor=Color3.fromRGB(79,79,79),
ScrollbarGrabTransparency=0,TitleBgColor=Color3.fromRGB(10,10,10),TitleBgTransparency=0,TitleBgActiveColor=Color3.
fromRGB(41,74,122),TitleBgActiveTransparency=0,TitleBgCollapsedColor=Color3.fromRGB(0,0,0),TitleBgCollapsedTransparency=
0.5,MenubarBgColor=Color3.fromRGB(36,36,36),MenubarBgTransparency=0,FrameBgColor=Color3.fromRGB(41,74,122),
FrameBgTransparency=0.46,FrameBgHoveredColor=Color3.fromRGB(66,150,250),FrameBgHoveredTransparency=0.46,
FrameBgActiveColor=Color3.fromRGB(66,150,250),FrameBgActiveTransparency=0.33,ButtonColor=Color3.fromRGB(66,150,250),
ButtonTransparency=0.6,ButtonHoveredColor=Color3.fromRGB(66,150,250),ButtonHoveredTransparency=0,ButtonActiveColor=
Color3.fromRGB(15,135,250),ButtonActiveTransparency=0,ImageColor=Color3.fromRGB(255,255,255),ImageTransparency=0,
SliderGrabColor=Color3.fromRGB(66,150,250),SliderGrabTransparency=0,SliderGrabActiveColor=Color3.fromRGB(66,150,250),
SliderGrabActiveTransparency=0,HeaderColor=Color3.fromRGB(66,150,250),HeaderTransparency=0.69,HeaderHoveredColor=Color3.
fromRGB(66,150,250),HeaderHoveredTransparency=0.2,HeaderActiveColor=Color3.fromRGB(66,150,250),HeaderActiveTransparency=
0,TabColor=Color3.fromRGB(46,89,148),TabTransparency=0.14,TabHoveredColor=Color3.fromRGB(66,150,250),
TabHoveredTransparency=0.2,TabActiveColor=Color3.fromRGB(51,105,173),TabActiveTransparency=0,SelectionImageObjectColor=
Color3.fromRGB(255,255,255),SelectionImageObjectTransparency=0.8,SelectionImageObjectBorderColor=Color3.fromRGB(255,255,
255),SelectionImageObjectBorderTransparency=0,TableBorderStrongColor=Color3.fromRGB(79,79,89),
TableBorderStrongTransparency=0,TableBorderLightColor=Color3.fromRGB(59,59,64),TableBorderLightTransparency=0,
TableRowBgColor=Color3.fromRGB(0,0,0),TableRowBgTransparency=1,TableRowBgAltColor=Color3.fromRGB(255,255,255),
TableRowBgAltTransparency=0.94,TableHeaderColor=Color3.fromRGB(48,48,51),TableHeaderTransparency=0,
NavWindowingHighlightColor=Color3.fromRGB(255,255,255),NavWindowingHighlightTransparency=0.3,NavWindowingDimBgColor=
Color3.fromRGB(204,204,204),NavWindowingDimBgTransparency=0.65,SeparatorColor=Color3.fromRGB(110,110,128),
SeparatorTransparency=0.5,CheckMarkColor=Color3.fromRGB(66,150,250),CheckMarkTransparency=0,PlotLinesColor=Color3.
fromRGB(156,156,156),PlotLinesTransparency=0,PlotLinesHoveredColor=Color3.fromRGB(255,110,89),
PlotLinesHoveredTransparency=0,PlotHistogramColor=Color3.fromRGB(230,179,0),PlotHistogramTransparency=0,
PlotHistogramHoveredColor=Color3.fromRGB(255,153,0),PlotHistogramHoveredTransparency=0,ResizeGripColor=Color3.fromRGB(66
,150,250),ResizeGripTransparency=0.8,ResizeGripHoveredColor=Color3.fromRGB(66,150,250),ResizeGripHoveredTransparency=
0.33,ResizeGripActiveColor=Color3.fromRGB(66,150,250),ResizeGripActiveTransparency=0.05},colorLight={TextColor=Color3.
fromRGB(0,0,0),TextTransparency=0,TextDisabledColor=Color3.fromRGB(153,153,153),TextDisabledTransparency=0,BorderColor=
Color3.fromRGB(64,64,64),BorderActiveColor=Color3.fromRGB(64,64,64),BorderTransparency=0.5,BorderActiveTransparency=0.2,
WindowBgColor=Color3.fromRGB(240,240,240),WindowBgTransparency=0,PopupBgColor=Color3.fromRGB(255,255,255),
PopupBgTransparency=0.02,TitleBgColor=Color3.fromRGB(245,245,245),TitleBgTransparency=0,TitleBgActiveColor=Color3.
fromRGB(209,209,209),TitleBgActiveTransparency=0,TitleBgCollapsedColor=Color3.fromRGB(255,255,255),
TitleBgCollapsedTransparency=0.5,MenubarBgColor=Color3.fromRGB(219,219,219),MenubarBgTransparency=0,ScrollbarGrabColor=
Color3.fromRGB(176,176,176),ScrollbarGrabTransparency=0.2,FrameBgColor=Color3.fromRGB(255,255,255),FrameBgTransparency=
0.6,FrameBgHoveredColor=Color3.fromRGB(66,150,250),FrameBgHoveredTransparency=0.6,FrameBgActiveColor=Color3.fromRGB(66,
150,250),FrameBgActiveTransparency=0.33,ButtonColor=Color3.fromRGB(66,150,250),ButtonTransparency=0.6,ButtonHoveredColor
=Color3.fromRGB(66,150,250),ButtonHoveredTransparency=0,ButtonActiveColor=Color3.fromRGB(15,135,250),
ButtonActiveTransparency=0,ImageColor=Color3.fromRGB(255,255,255),ImageTransparency=0,HeaderColor=Color3.fromRGB(66,150,
250),HeaderTransparency=0.31,HeaderHoveredColor=Color3.fromRGB(66,150,250),HeaderHoveredTransparency=0.2,
HeaderActiveColor=Color3.fromRGB(66,150,250),HeaderActiveTransparency=0,TabColor=Color3.fromRGB(195,203,213),
TabTransparency=0.07,TabHoveredColor=Color3.fromRGB(66,150,250),TabHoveredTransparency=0.2,TabActiveColor=Color3.
fromRGB(152,186,255),TabActiveTransparency=0,SliderGrabColor=Color3.fromRGB(61,133,224),SliderGrabTransparency=0,
SliderGrabActiveColor=Color3.fromRGB(117,138,204),SliderGrabActiveTransparency=0,SelectionImageObjectColor=Color3.
fromRGB(0,0,0),SelectionImageObjectTransparency=0.8,SelectionImageObjectBorderColor=Color3.fromRGB(0,0,0),
SelectionImageObjectBorderTransparency=0,TableBorderStrongColor=Color3.fromRGB(145,145,163),
TableBorderStrongTransparency=0,TableBorderLightColor=Color3.fromRGB(173,173,189),TableBorderLightTransparency=0,
TableRowBgColor=Color3.fromRGB(0,0,0),TableRowBgTransparency=1,TableRowBgAltColor=Color3.fromRGB(77,77,77),
TableRowBgAltTransparency=0.91,TableHeaderColor=Color3.fromRGB(199,222,250),TableHeaderTransparency=0,
NavWindowingHighlightColor=Color3.fromRGB(179,179,179),NavWindowingHighlightTransparency=0.3,NavWindowingDimBgColor=
Color3.fromRGB(51,51,51),NavWindowingDimBgTransparency=0.8,SeparatorColor=Color3.fromRGB(99,99,99),SeparatorTransparency
=0.38,CheckMarkColor=Color3.fromRGB(66,150,250),CheckMarkTransparency=0,PlotLinesColor=Color3.fromRGB(99,99,99),
PlotLinesTransparency=0,PlotLinesHoveredColor=Color3.fromRGB(255,110,89),PlotLinesHoveredTransparency=0,
PlotHistogramColor=Color3.fromRGB(230,179,0),PlotHistogramTransparency=0,PlotHistogramHoveredColor=Color3.fromRGB(255,
153,0),PlotHistogramHoveredTransparency=0,ResizeGripColor=Color3.fromRGB(89,89,89),ResizeGripTransparency=0.83,
ResizeGripHoveredColor=Color3.fromRGB(66,150,250),ResizeGripHoveredTransparency=0.33,ResizeGripActiveColor=Color3.
fromRGB(66,150,250),ResizeGripActiveTransparency=0.05},sizeDefault={ItemWidth=UDim.new(1,0),ContentWidth=UDim.new(0.65,0
),ContentHeight=UDim.new(0,0),WindowPadding=Vector2.new(8,8),WindowResizePadding=Vector2.new(6,6),FramePadding=Vector2.
new(4,3),ItemSpacing=Vector2.new(8,4),ItemInnerSpacing=Vector2.new(4,4),CellPadding=Vector2.new(4,2),
DisplaySafeAreaPadding=Vector2.new(0,0),SeparatorTextPadding=Vector2.new(20,3),IndentSpacing=21,TextFont=Font.fromEnum(
Enum.Font.Code),TextSize=13,FrameBorderSize=0,FrameRounding=0,GrabRounding=0,WindowRounding=0,WindowBorderSize=1,
WindowTitleAlign=Enum.LeftRight.Left,PopupBorderSize=1,PopupRounding=0,ScrollbarSize=7,GrabMinSize=10,
SeparatorTextBorderSize=3,ImageBorderSize=2},sizeClear={ItemWidth=UDim.new(1,0),ContentWidth=UDim.new(0.65,0),
ContentHeight=UDim.new(0,0),WindowPadding=Vector2.new(12,8),WindowResizePadding=Vector2.new(8,8),FramePadding=Vector2.
new(6,4),ItemSpacing=Vector2.new(8,8),ItemInnerSpacing=Vector2.new(8,8),CellPadding=Vector2.new(4,4),
DisplaySafeAreaPadding=Vector2.new(8,8),SeparatorTextPadding=Vector2.new(24,6),IndentSpacing=25,TextFont=Font.fromEnum(
Enum.Font.Ubuntu),TextSize=15,FrameBorderSize=1,FrameRounding=4,GrabRounding=4,WindowRounding=4,WindowBorderSize=1,
WindowTitleAlign=Enum.LeftRight.Center,PopupBorderSize=1,PopupRounding=4,ScrollbarSize=9,GrabMinSize=14,
SeparatorTextBorderSize=4,ImageBorderSize=4},utilityDefault={UseScreenGUIs=true,IgnoreGuiInset=false,ScreenInsets=Enum.
ScreenInsets.CoreUISafeInsets,Parent=nil,RichText=false,TextWrapped=false,DisplayOrderOffset=127,ZIndexOffset=0,
MouseDoubleClickTime=0.3,MouseDoubleClickMaxDist=6,HoverColor=Color3.fromRGB(255,255,0),HoverTransparency=0.1}}return f
end)()end,function()local b,c,d=a(8)local e return(function(...)local f=d(c.Parent.Types)return function(g:f.Iris)local
h,i,j,k,l,m,n,o,p,q=g.State(true),g.State(false),g.State(false),g.State(false),g.State(false),g.State(false),g.State(
false),g.State(false),g.State(Color3.fromRGB(115,140,152)),g.State(0)table.insert(g.Internal._initFunctions,function()
local r=Instance.new'Frame'r.Name='Background'r.Size=UDim2.fromScale(1,1)r.BackgroundColor3=p.value r.
BackgroundTransparency=q.value local s if g._config.UseScreenGUIs then s=Instance.new'ScreenGui's.Name='Iris_Background'
s.IgnoreGuiInset=true s.DisplayOrder=g._config.DisplayOrderOffset-1 s.ScreenInsets=Enum.ScreenInsets.None s.Enabled=true
r.Parent=s else r.ZIndex=g._config.DisplayOrderOffset-1 s=r end p:onChange(function(t:Color3)r.BackgroundColor3=t end)q:
onChange(function(t:number)r.BackgroundTransparency=t end)o:onChange(function(t:boolean)if t then s.Parent=g.Internal.
parentInstance else s.Parent=nil end end)end)local function r(s:string)g.PushConfig{TextColor=g._config.
TextDisabledColor}local t=g.Text{'(?)'}g.PopConfig()g.PushConfig{ContentWidth=UDim.new(0,350)}if t.hovered()then g.
Tooltip{s}end g.PopConfig()end local function s(t:string,u:string)g.SameLine()do g.Text{t}r(u)end g.End()end local t,u={
Basic=function()g.Tree{'Basic'}do g.SeparatorText{'Basic'}local t=g.State(1)g.Button{'Button'}g.SmallButton{
'SmallButton'}g.Text{'Text'}g.TextWrapped{string.rep('Text Wrapped ',5)}g.TextColored{'Colored Text',Color3.fromRGB(255,
128,0)}g.Text{`Rich Text: <b>bold text</b> <i>italic text</i> <u>underline text</u> <s>strikethrough text</s> <font color= "rgb(240, 40, 10)">red text</font> <font size="32">bigger text</font>`
,true,nil,true}g.SameLine()do g.RadioButton({"Index '1'",1},{index=t})g.RadioButton({"Index 'two'",'two'},{index=t})if g
.RadioButton({"Index 'false'",false},{index=t}).active()==false then if g.SmallButton{'Select last'}.clicked()then t:
set(false)end end end g.End()g.Text{'The Index is: '..tostring(t.value)}g.SeparatorText{'Inputs'}g.InputNum{}g.DragNum{}
g.SliderNum{}end g.End()end,Image=function()g.Tree{'Image'}do g.SeparatorText{'Image Controls'}local t,u,v,w,x=g.State
'rbxasset://textures/ui/common/robux.png',g.State(UDim2.fromOffset(100,100)),g.State(Rect.new(0,0,0,0)),g.State(Enum.
ScaleType.Stretch),g.State(false)local y,z,A=g.ComputedState(x,function(y)return y and Enum.ResamplerMode.Pixelated or
Enum.ResamplerMode.Default end),g.State(g._config.ImageColor),g.State(g._config.ImageTransparency)g.InputColor4({
'Image Tint'},{color=z,transparency=A})g.Combo({'Asset'},{index=t})do g.Selectable({'Robux Small',
'rbxasset://textures/ui/common/robux.png'},{index=t})g.Selectable({'Robux Large',
'rbxasset://textures//ui/common/robux@3x.png'},{index=t})g.Selectable({'Loading Texture',
'rbxasset://textures//loading/darkLoadingTexture.png'},{index=t})g.Selectable({'Hue-Saturation Gradient',
'rbxasset://textures//TagEditor/huesatgradient.png'},{index=t})g.Selectable({'famfamfam.png (WHY?)',
'rbxasset://textures//TagEditor/famfamfam.png'},{index=t})end g.End()g.SliderUDim2({'Image Size',nil,nil,UDim2.new(1,240
,1,240)},{number=u})g.SliderRect({'Image Rect',nil,nil,Rect.new(256,256,256,256)},{number=v})g.Combo({'Scale Type'},{
index=w})do g.Selectable({'Stretch',Enum.ScaleType.Stretch},{index=w})g.Selectable({'Fit',Enum.ScaleType.Fit},{index=w})
g.Selectable({'Crop',Enum.ScaleType.Crop},{index=w})end g.End()g.Checkbox({'Pixelated'},{isChecked=x})g.PushConfig{
ImageColor=z:get(),ImageTransparency=A:get()}g.Image{t:get(),u:get(),v:get(),w:get(),y:get()}g.PopConfig()g.
SeparatorText{'Tile'}local B=g.State(UDim2.fromScale(0.5,0.5))g.SliderUDim2({'Tile Size',nil,nil,UDim2.new(1,240,1,240)}
,{number=B})g.PushConfig{ImageColor=z:get(),ImageTransparency=A:get()}g.Image{'rbxasset://textures/grid2.png',u:get(),
nil,Enum.ScaleType.Tile,y:get(),B:get()}g.PopConfig()g.SeparatorText{'Slice'}local C=g.State(1)g.SliderNum({
'Image Slice Scale',0.1,0.1,5},{number=C})g.PushConfig{ImageColor=z:get(),ImageTransparency=A:get()}g.Image({
'rbxasset://textures/ui/chatBubble_blue_notify_bkg.png',u:get(),nil,Enum.ScaleType.Slice,y:get(),nil,Rect.new(12,12,56,
56),1},C:get())g.PopConfig()g.SeparatorText{'Image Button'}local D=g.State(0)g.SameLine()do g.PushConfig{ImageColor=z:
get(),ImageTransparency=A:get()}if g.ImageButton{'rbxasset://textures/AvatarCompatibilityPreviewer/add.png',UDim2.
fromOffset(20,20)}.clicked()then D:set(D.value+1)end g.PopConfig()g.Text{`Click count: {D.value}`}end g.End()end g.End()
end,Selectable=function()g.Tree{'Selectable'}do local t=g.State(2)g.Selectable({'Selectable #1',1},{index=t})g.
Selectable({'Selectable #2',2},{index=t})if g.Selectable({'Double click Selectable',3,true},{index=t}).doubleClicked()
then t:set(3)end g.Selectable({'Impossible to select',4,true},{index=t})if g.Button{'Select last'}.clicked()then t:set(4
)end g.Selectable{'Independent Selectable'}end g.End()end,Combo=function()g.Tree{'Combo'}do g.PushConfig{ContentWidth=
UDim.new(1,-200)}local t,u,v=(g.State'No Selection')g.SameLine()do u=g.Checkbox{'No Preview'}v=g.Checkbox{'No Button'}if
u.checked()and v.isChecked.value==true then v.isChecked:set(false)end if v.checked()and u.isChecked.value==true then u.
isChecked:set(false)end end g.End()g.Combo({'Basic Usage',v.isChecked:get(),u.isChecked:get()},{index=t})do g.
Selectable({'Select 1','One'},{index=t})g.Selectable({'Select 2','Two'},{index=t})g.Selectable({'Select 3','Three'},{
index=t})end g.End()g.ComboArray({'Using ComboArray'},{index='No Selection'},{'Red','Green','Blue'})local w={}for x=1,50
do table.insert(w,tostring(x))end g.ComboArray({'Height Test'},{index='1'},w)local x=g.State'7 AM'g.Combo({
'Combo with Inner widgets'},{index=x})do g.Tree{'Morning Shifts'}do g.Selectable({'Shift at 7 AM','7 AM'},{index=x})g.
Selectable({'Shift at 11 AM','11 AM'},{index=x})g.Selectable({'Shift at 3 PM','3 PM'},{index=x})end g.End()g.Tree{
'Night Shifts'}do g.Selectable({'Shift at 6 PM','6 PM'},{index=x})g.Selectable({'Shift at 9 PM','9 PM'},{index=x})end g.
End()end g.End()local y=g.ComboEnum({'Using ComboEnum'},{index=Enum.UserInputState.Begin},Enum.UserInputState)g.Text{
'Selected: '..y.index:get().Name}g.PopConfig()end g.End()end,Tree=function()g.Tree{'Trees'}do g.Tree{
'Tree using SpanAvailWidth',true}do r
[[SpanAvailWidth determines if the Tree is selectable from its entire with, or only the text area]]end g.End()local t=g.
Tree{'Tree with Children'}do g.Text{'Im inside the first tree!'}g.Button{'Im a button inside the first tree!'}g.Tree{
'Im a tree inside the first tree!'}do g.Text{'I am the innermost text!'}end g.End()end g.End()g.Checkbox({
'Toggle above tree'},{isChecked=t.state.isUncollapsed})end g.End()end,CollapsingHeader=function()g.Tree{
'Collapsing Headers'}do g.CollapsingHeader{'A header'}do g.Text{'This is under the first header!'}end g.End()local t=g.
State(false)g.CollapsingHeader({'Another header'},{isUncollapsed=t})do if g.Button{'Shhh... secret button!'}.clicked()
then t:set(true)end end g.End()end g.End()end,Group=function()g.Tree{'Groups'}do g.SameLine()do g.Group()do g.Text{
'I am in group A'}g.Button{'Im also in A'}end g.End()g.Separator()g.Group()do g.Text{'I am in group B'}g.Button{
'Im also in B'}g.Button{'Also group B'}end g.End()end g.End()end g.End()end,Tab=function()g.Tree{'Tabs'}do g.Tree{
'Simple'}do g.TabBar()do g.Tab{'Apples'}do g.Text{'Who loves apples?'}end g.End()g.Tab{'Broccoli'}do g.Text{
'And what about broccoli?'}end g.End()g.Tab{'Carrots'}do g.Text{'But carrots are the best.'}end g.End()end g.End()g.
Separator()g.Text{'Very important questions.'}end g.End()g.Tree{'Closable'}do local t,u,v=g.State(true),g.State(true),g.
State(true)g.TabBar()do g.Tab({'\u{1f34e}',true},{isOpened=t})do g.Text{'Who loves apples?'}if g.Button{
"I don't like apples."}.clicked()then t:set(false)end end g.End()g.Tab({'\u{1f966}',true},{isOpened=u})do g.Text{
'And what about broccoli?'}if g.Button{'Not for me.'}.clicked()then u:set(false)end end g.End()g.Tab({'\u{1f955}',true},
{isOpened=v})do g.Text{'But carrots are the best.'}if g.Button{'I disagree with you.'}.clicked()then v:set(false)end end
g.End()end g.End()g.Separator()if g.Button{'Actually, let me reconsider it.'}.clicked()then t:set(true)u:set(true)v:set(
true)end end g.End()end g.End()end,Indent=function()g.Tree{'Indents'}g.Text{'Not Indented'}g.Indent()do g.Text{
'Indented'}g.Indent{7}do g.Text{'Indented by 7 more pixels'}g.End()g.Indent{-7}do g.Text{'Indented by 7 less pixels'}end
g.End()end g.End()end g.End()end,Input=function()g.Tree{'Input'}do local t,u,v,w,x,y=g.State(false),g.State(false),g.
State(0),g.State(100),g.State(1),g.State'%d'g.PushConfig{ContentWidth=UDim.new(1,-120)}local z=g.InputNum{[g.Args.
InputNum.Text]='Input Number',[g.Args.InputNum.NoButtons]=u.value,[g.Args.InputNum.Min]=v.value,[g.Args.InputNum.Max]=w.
value,[g.Args.InputNum.Increment]=x.value,[g.Args.InputNum.Format]={y.value}}g.PopConfig()g.Text{'The Value is: '..z.
number.value}if g.Button{'Randomize Number'}.clicked()then z.number:set(math.random(1,99))end local A,B=g.Checkbox({
'NoField'},{isChecked=t}),g.Checkbox({'NoButtons'},{isChecked=u})if A.checked()and B.isChecked.value==true then B.
isChecked:set(false)end if B.checked()and A.isChecked.value==true then A.isChecked:set(false)end g.PushConfig{
ContentWidth=UDim.new(1,-120)}g.InputVector2{'InputVector2'}g.InputVector3{'InputVector3'}g.InputUDim{'InputUDim'}g.
InputUDim2{'InputUDim2'}local C,D,E,F=g.State(false),g.State(false),g.State(Color3.new()),g.State(0)g.SliderNum({
'Transparency',0.01,0,1},{number=F})g.InputColor3({'InputColor3',C:get(),D:get()},{color=E})g.InputColor4({'InputColor4'
,C:get(),D:get()},{color=E,transparency=F})g.SameLine()g.Text{`#{E:get():ToHex()}`}g.Checkbox({'Use Floats'},{isChecked=
C})g.Checkbox({'Use HSV'},{isChecked=D})g.End()g.PopConfig()g.Separator()g.SameLine()do g.Text{'Slider Numbers'}r
'ctrl + click slider number widgets to input a number'end g.End()g.PushConfig{ContentWidth=UDim.new(1,-120)}g.SliderNum{
'Slide Int',1,1,8}g.SliderNum{'Slide Float',0.01,0,100}g.SliderNum{'Small Numbers',0.001,-2,1,'%f radians'}g.SliderNum{
'Odd Ranges',0.001,-math.pi,math.pi,'%f radians'}g.SliderNum{'Big Numbers',1e4,1e5,1e7}g.SliderNum{'Few Numbers',1,0,3}g
.PopConfig()g.Separator()g.SameLine()do g.Text{'Drag Numbers'}r
[[ctrl + click or double click drag number widgets to input a number, hold shift/alt while dragging to increase/decrease speed]]
end g.End()g.PushConfig{ContentWidth=UDim.new(1,-120)}g.DragNum{'Drag Int'}g.DragNum{'Slide Float',0.001,-10,10}g.
DragNum{'Percentage',1,0,100,'%d %%'}g.PopConfig()end g.End()end,InputText=function()g.Tree{'Input Text'}do local t=g.
InputText{'Input Text Test','Input Text here'}g.Text{'The text is: '..t.text.value}end g.End()end,MultiInput=function()g
.Tree{'Multi-Component Input'}do local t,u,v,w,x,y=g.State(Vector2.new()),g.State(Vector3.new()),g.State(UDim.new()),g.
State(UDim2.new()),g.State(Color3.new()),g.State(Rect.new(0,0,0,0))g.SeparatorText{'Input'}g.InputVector2({},{number=t})
g.InputVector3({},{number=u})g.InputUDim({},{number=v})g.InputUDim2({},{number=w})g.InputRect({},{number=y})g.
SeparatorText{'Drag'}g.DragVector2({},{number=t})g.DragVector3({},{number=u})g.DragUDim({},{number=v})g.DragUDim2({},{
number=w})g.DragRect({},{number=y})g.SeparatorText{'Slider'}g.SliderVector2({},{number=t})g.SliderVector3({},{number=u})
g.SliderUDim({},{number=v})g.SliderUDim2({},{number=w})g.SliderRect({},{number=y})g.SeparatorText{'Color'}g.InputColor3(
{},{color=x})g.InputColor4({},{color=x})end g.End()end,Tooltip=function()g.PushConfig{ContentWidth=UDim.new(0,250)}g.
Tree{'Tooltip'}do if g.Text{'Hover over me to reveal a tooltip'}.hovered()then g.Tooltip{
'I am some helpful tooltip text'}end local t,u=g.State'Hello ',g.State(1)if g.InputNum({'# of repeat',1,1,50},{number=u}
).numberChanged()then t:set(string.rep('Hello ',u:get()))end if g.Checkbox{'Show dynamic text tooltip'}.state.isChecked.
value then g.Tooltip{t:get()}end end g.End()g.PopConfig()end,Plotting=function()g.Tree{'Plotting'}do g.SeparatorText{
'Progress'}local t,u=os.clock()*15,g.State(0)local v=math.clamp((math.abs(t%100-50))-7.5,0,35)/35 u:set(v)g.ProgressBar(
{'Progress Bar'},{progress=u})g.ProgressBar({'Progress Bar',`{math.floor(u:get()*1753)}/1753`},{progress=u})g.
SeparatorText{'Graphs'}do local w=g.State{0.5,0.8,0.2,0.9,0.1,0.6,0.4,0.7,0.3,0}g.PlotHistogram({'Histogram',100,0,1,
'random'},{values=w})g.PlotLines({'Lines',100,0,1,'random'},{values=w})end do local w,x,y,z,A,B=g.State'Cos',g.State(37)
,g.State(0),g.State{},g.State(0),g.Checkbox{'Animate'}local C,D=g.ComboArray({'Plotting Function'},{index=w},{'Sin',
'Cos','Tan','Saw'}),g.SliderNum({'Samples',1,1,145,'%d samples'},{number=x})if g.SliderNum({'Baseline',0.1,-1,1},{number
=y}).numberChanged()then z:set(z.value,true)end if B.state.isChecked.value or C.closed()or D.numberChanged()or#z.value==
0 then if B.state.isChecked.value then A:set(A.value+g.Internal._deltaTime)end local E,F=math.floor(A.value*30)-1,w.
value table.clear(z.value)for G=1,x.value do if F=='Sin'then z.value[G]=math.sin(math.rad(5*(G+E)))elseif F=='Cos'then z
.value[G]=math.cos(math.rad(5*(G+E)))elseif F=='Tan'then z.value[G]=math.tan(math.rad(5*(G+E)))elseif F=='Saw'then z.
value[G]=if(G%2)==(E%2)then 1 else-1 end end z:set(z.value,true)end g.PlotHistogram({'Histogram',100,-1,1,'',y:get()},{
values=z})g.PlotLines({'Lines',100,-1,1},{values=z})end end g.End()end},{'Basic','Image','Selectable','Combo','Tree',
'CollapsingHeader','Group','Tab','Indent','Input','MultiInput','InputText','Tooltip','Plotting'}local function v()local
w=g.Tree{'Recursive Tree'}do if w.state.isUncollapsed.value then v()end end g.End()end local function w(x)local y g.
Window({'Recursive Window'},{size=g.State(Vector2.new(175,100)),isOpened=x})do y=g.Checkbox{'Recurse Again'}end g.End()
if y.isChecked.value then w(y.isChecked)end end local function x()local y=g.Window({'Runtime Info'},{isOpened=j})do
local z,A,B,C,D=g.Internal._lastVDOM,g.Internal._states,g.State(3),g.State(0),g.State(os.clock())g.SameLine()do g.
InputNum({[g.Args.InputNum.Text]='',[g.Args.InputNum.Format]='%d Seconds',[g.Args.InputNum.Max]=10},{number=B})if g.
Button{'Disable'}.clicked()then g.Disabled=true task.delay(B:get(),function()g.Disabled=false end)end end g.End()local E
=os.clock()local F=E-D.value C.value+=(F-C.value)*0.2 D.value=E g.Text{string.format('Average %.3f ms/frame (%.1f FPS)',
C.value*1000,1/C.value)}g.Text{string.format('Window Position: (%d, %d), Window Size: (%d, %d)',y.position.value.X,y.
position.value.Y,y.size.value.X,y.size.value.Y)}g.SameLine()do g.Text{'Enter an ID to learn more about it.'}r
[[every widget and state has an ID which Iris tracks to remember which widget is which. below lists all widgets and states, with their respective IDs]]
end g.End()g.PushConfig{ItemWidth=UDim.new(1,-150)}local G=g.InputText({'ID field'},{text=g.State(y.ID)}).state.text.
value g.PopConfig()g.Indent()do local H,I=z[G],A[G]if H then g.Table{1}g.Text{string.format('The ID, "%s", is a widget',
G)}g.NextRow()g.Text{string.format('Widget is type: %s',H.type)}g.NextRow()g.Tree({'Widget has Args:'},{isUncollapsed=g.
State(true)})for J,K in H.arguments do g.Text{J..' - '..tostring(K)}end g.End()g.NextRow()if H.state then g.Tree({
'Widget has State:'},{isUncollapsed=g.State(true)})for J,K in H.state do g.Text{J..' - '..tostring(K.value)}end g.End()
end g.End()elseif I then g.Table{1}g.Text{string.format('The ID, "%s", is a state',G)}g.NextRow()g.Text{string.format(
'Value is type: %s, Value = %s',typeof(I.value),tostring(I.value))}g.NextRow()g.Tree({'state has connected widgets:'},{
isUncollapsed=g.State(true)})for J,K in I.ConnectedWidgets do g.Text{J..' - '..K.type}end g.End()g.NextRow()g.Text{
string.format('state has: %d connected functions',#I.ConnectedFunctions)}g.End()else g.Text{string.format(
'The ID, "%s", is not a state or widget',G)}end end g.End()if g.Tree{'Widgets'}.state.isUncollapsed.value then local H,I
=0,''for J,K in z do H+=1 I..='\n'..K.ID..' - '..K.type end g.Text{'Number of Widgets: '..H}g.Text{I}end g.End()if g.
Tree{'States'}.state.isUncollapsed.value then local H,I=0,''for J,K in A do H+=1 I..='\n'..J..' - '..tostring(K.value)
end g.Text{'Number of States: '..H}g.Text{I}end g.End()end g.End()end local function y()g.Window({'Debug Panel'},{
isOpened=n})do g.CollapsingHeader{'Widgets'}do g.SeparatorText{'GuiService'}g.Text{`GuiOffset: {g.Internal._utility.
GuiOffset}`}g.Text{`MouseOffset: {g.Internal._utility.MouseOffset}`}g.SeparatorText{'UserInputService'}g.Text{`MousePosition: {
g.Internal._utility.UserInputService:GetMouseLocation()}`}g.Text{`MouseLocation: {g.Internal._utility.getMouseLocation()
}`}g.Text{`Left Control: {g.Internal._utility.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)}`}g.Text{`Right Control: {
g.Internal._utility.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)}`}end g.End()end g.End()end local function z()
if g.Menu{'Recursive'}.state.isOpened.value then g.MenuItem{'New',Enum.KeyCode.N,Enum.ModifierKey.Ctrl}g.MenuItem{'Open'
,Enum.KeyCode.O,Enum.ModifierKey.Ctrl}g.MenuItem{'Save',Enum.KeyCode.S,Enum.ModifierKey.Ctrl}g.Separator()g.MenuToggle{
'Autosave'}g.MenuToggle{'Checked'}g.Separator()g.Menu{'Options'}g.MenuItem{'Red'}g.MenuItem{'Yellow'}g.MenuItem{'Green'}
g.MenuItem{'Blue'}g.Separator()z()g.End()end g.End()end local function A()g.MenuBar()do g.Menu{'File'}do g.MenuItem{
'New',Enum.KeyCode.N,Enum.ModifierKey.Ctrl}g.MenuItem{'Open',Enum.KeyCode.O,Enum.ModifierKey.Ctrl}g.MenuItem{'Save',Enum
.KeyCode.S,Enum.ModifierKey.Ctrl}z()if g.MenuItem{'Quit',Enum.KeyCode.Q,Enum.ModifierKey.Alt}.clicked()then h:set(false)
end end g.End()g.Menu{'Examples'}do g.MenuToggle({'Recursive Window'},{isChecked=i})g.MenuToggle({'Windowless'},{
isChecked=l})g.MenuToggle({'Main Menu Bar'},{isChecked=m})end g.End()g.Menu{'Tools'}do g.MenuToggle({'Runtime Info'},{
isChecked=j})g.MenuToggle({'Style Editor'},{isChecked=k})g.MenuToggle({'Debug Panel'},{isChecked=n})end g.End()end g.
End()end local function B()A()end local C do C=function()local D={{'Sizing',function()local D=g.State{}g.SameLine()do if
g.Button{'Update'}.clicked()then g.UpdateGlobalConfig(D.value)D:set{}end r'Update the global config with these changes.'
end g.End()local function E(F:string,G:{any})local H=g[F](G,{number=g.WeakState(g._config[G[1] ])})if H.numberChanged()
then D.value[G[1] ]=H.number:get()end end local function F(G:{any})local H=g.Checkbox(G,{isChecked=g.WeakState(g._config
[G[1] ])})if H.checked()or H.unchecked()then D.value[G[1] ]=H.isChecked:get()end end g.SeparatorText{'Main'}E(
'SliderVector2',{'WindowPadding',nil,Vector2.zero,Vector2.new(20,20)})E('SliderVector2',{'WindowResizePadding',nil,
Vector2.zero,Vector2.new(20,20)})E('SliderVector2',{'FramePadding',nil,Vector2.zero,Vector2.new(20,20)})E(
'SliderVector2',{'ItemSpacing',nil,Vector2.zero,Vector2.new(20,20)})E('SliderVector2',{'ItemInnerSpacing',nil,Vector2.
zero,Vector2.new(20,20)})E('SliderVector2',{'CellPadding',nil,Vector2.zero,Vector2.new(20,20)})E('SliderNum',{
'IndentSpacing',1,0,36})E('SliderNum',{'ScrollbarSize',1,0,20})E('SliderNum',{'GrabMinSize',1,0,20})g.SeparatorText{
'Borders & Rounding'}E('SliderNum',{'FrameBorderSize',0.1,0,1})E('SliderNum',{'WindowBorderSize',0.1,0,1})E('SliderNum',
{'PopupBorderSize',0.1,0,1})E('SliderNum',{'SeparatorTextBorderSize',1,0,20})E('SliderNum',{'FrameRounding',1,0,12})E(
'SliderNum',{'GrabRounding',1,0,12})E('SliderNum',{'PopupRounding',1,0,12})g.SeparatorText{'Widgets'}E('SliderVector2',{
'DisplaySafeAreaPadding',nil,Vector2.zero,Vector2.new(20,20)})E('SliderVector2',{'SeparatorTextPadding',nil,Vector2.zero
,Vector2.new(36,36)})E('SliderUDim',{'ItemWidth',nil,UDim.new(),UDim.new(1,200)})E('SliderUDim',{'ContentWidth',nil,UDim
.new(),UDim.new(1,200)})E('SliderNum',{'ImageBorderSize',1,0,12})local G=g.ComboEnum({'WindowTitleAlign'},{index=g.
WeakState(g._config.WindowTitleAlign)},Enum.LeftRight)if G.closed()then D.value.WindowTitleAlign=G.index:get()end F{
'RichText'}F{'TextWrapped'}g.SeparatorText{'Config'}F{'UseScreenGUIs'}E('DragNum',{'DisplayOrderOffset',1,0})E('DragNum'
,{'ZIndexOffset',1,0})E('SliderNum',{'MouseDoubleClickTime',0.1,0,5})E('SliderNum',{'MouseDoubleClickMaxDist',0.1,0,20})
end},{'Colors',function()local D=g.State{}g.SameLine()do if g.Button{'Update'}.clicked()then g.UpdateGlobalConfig(D.
value)D:set{}end r'Update the global config with these changes.'end g.End()local E={'Text','TextDisabled','WindowBg',
'PopupBg','Border','BorderActive','ScrollbarGrab','TitleBg','TitleBgActive','TitleBgCollapsed','MenubarBg','FrameBg',
'FrameBgHovered','FrameBgActive','Button','ButtonHovered','ButtonActive','Image','SliderGrab','SliderGrabActive',
'Header','HeaderHovered','HeaderActive','SelectionImageObject','SelectionImageObjectBorder','TableBorderStrong',
'TableBorderLight','TableRowBg','TableRowBgAlt','NavWindowingHighlight','NavWindowingDimBg','Separator','CheckMark'}for
F,G in E do local H=g.InputColor4({G},{color=g.WeakState(g._config[G..'Color']),transparency=g.WeakState(g._config[G..
'Transparency'])})if H.numberChanged()then D.value[G..'Color']=H.color:get()D.value[G..'Transparency']=H.transparency:
get()end end end},{'Fonts',function()local D=g.State{}g.SameLine()do if g.Button{'Update'}.clicked()then g.
UpdateGlobalConfig(D.value)D:set{}end r'Update the global config with these changes.'end g.End()local E:{[string]:Font}=
{['Code (default)']=Font.fromEnum(Enum.Font.Code),['Ubuntu (template)']=Font.fromEnum(Enum.Font.Ubuntu),Arial=Font.
fromEnum(Enum.Font.Arial),Highway=Font.fromEnum(Enum.Font.Highway),Roboto=Font.fromEnum(Enum.Font.Roboto),['Roboto Mono'
]=Font.fromEnum(Enum.Font.RobotoMono),['Noto Sans']=Font.new'rbxassetid://12187370747',['Builder Sans']=Font.fromEnum(
Enum.Font.BuilderSans),['Builder Mono']=Font.new'rbxassetid://16658246179',Sono=Font.new'rbxassetid://12187374537'}g.
Text{`Current Font: {g._config.TextFont.Family} Weight: {g._config.TextFont.Weight} Style: {g._config.TextFont.Style}`}g
.SeparatorText{'Size'}local F=g.SliderNum({'Font Size',1,4,20},{number=g.WeakState(g._config.TextSize)})if F.
numberChanged()then D.value.TextSize=F.state.number:get()end g.SeparatorText{'Properties'}local G,H,I=g.WeakState(g.
_config.TextFont.Family),g.ComboEnum({'Font Weight'},{index=g.WeakState(g._config.TextFont.Weight)},Enum.FontWeight),g.
ComboEnum({'Font Style'},{index=g.WeakState(g._config.TextFont.Style)},Enum.FontStyle)g.SeparatorText{'Fonts'}for J,K in
E do K=Font.new(K.Family,H.state.index.value,I.state.index.value)g.SameLine()do g.PushConfig{TextFont=K}if g.Selectable(
{`{J} | "The quick brown fox jumps over the lazy dog."`,K.Family},{index=G}).selected()then D.value.TextFont=K end g.
PopConfig()end g.End()end end}}g.Window({'Style Editor'},{isOpened=k})do g.Text{
'Customize the look of Iris in realtime.'}local E=g.State'Dark Theme'if g.ComboArray({'Theme'},{index=E},{'Dark Theme',
'Light Theme'}).closed()then if E.value=='Dark Theme'then g.UpdateGlobalConfig(g.TemplateConfig.colorDark)elseif E.value
=='Light Theme'then g.UpdateGlobalConfig(g.TemplateConfig.colorLight)end end local F=g.State'Classic Size'if g.
ComboArray({'Size'},{index=F},{'Classic Size','Larger Size'}).closed()then if F.value=='Classic Size'then g.
UpdateGlobalConfig(g.TemplateConfig.sizeDefault)elseif F.value=='Larger Size'then g.UpdateGlobalConfig(g.TemplateConfig.
sizeClear)end end g.SameLine()do if g.Button{'Revert'}.clicked()then g.UpdateGlobalConfig(g.TemplateConfig.colorDark)g.
UpdateGlobalConfig(g.TemplateConfig.sizeDefault)E:set'Dark Theme'F:set'Classic Size'end r
'Reset Iris to the default theme and size.'end g.End()g.TabBar()do for G,H in ipairs(D)do g.Tab{H[1]}do D[G][2]()end g.
End()end end g.End()g.Separator()end g.End()end end local function D()g.CollapsingHeader{'Widget Event Interactivity'}do
local E=g.State(0)if g.Button{'Click to increase Number'}.clicked()then E:set(E:get()+1)end g.Text{'The Number is: '..E:
get()}g.Separator()local F,G=g.State(false),g.State'clicked'g.SameLine()do g.RadioButton({'clicked','clicked'},{index=G}
)g.RadioButton({'rightClicked','rightClicked'},{index=G})g.RadioButton({'doubleClicked','doubleClicked'},{index=G})g.
RadioButton({'ctrlClicked','ctrlClicked'},{index=G})end g.End()g.SameLine()do local H=g.Button{G:get()..
' to reveal text'}if H[G:get()]()then F:set(not F:get())end if F:get()then g.Text{'Here i am!'}end end g.End()g.
Separator()local H=g.State(0)g.SameLine()do if g.Button{'Click to show text for 20 frames'}.clicked()then H:set(20)end
if H:get()>0 then g.Text{'Here i am!'}end end g.End()H:set(math.max(0,H:get()-1))g.Text{'Text Timer: '..H:get()}local I=
g.Checkbox{'Event-tracked checkbox'}g.Indent()do g.Text{'unchecked: '..tostring(I.unchecked())}g.Text{'checked: '..
tostring(I.checked())}end g.End()g.SameLine()do if g.Button{'Hover over me'}.hovered()then g.Text{
'The button is hovered'}end end g.End()end g.End()end local function E()g.CollapsingHeader{'Widget State Interactivity'}
do local F=g.Checkbox{'Widget-Generated State'}g.Text{`isChecked: {F.state.isChecked.value}\n`}local G=g.State(false)
local H=g.Checkbox({'User-Generated State'},{isChecked=G})g.Text{`isChecked: {H.state.isChecked.value}\n`}local I=g.
Checkbox{'Widget Coupled State'}local J=g.Checkbox({'Coupled to above Checkbox'},{isChecked=I.state.isChecked})g.Text{`isChecked: {
J.state.isChecked.value}\n`}local K=g.State(false)local L,M=g.Checkbox({'Widget and Code Coupled State'},{isChecked=K}),
g.Button{'Click to toggle above checkbox'}if M.clicked()then K:set(not K:get())end g.Text{`isChecked: {K.value}\n`}local
N=g.State(true)local O,P=g.ComputedState(N,function(O)return not O end),g.Checkbox({'ComputedState (dynamic coupling)'},
{isChecked=N})local Q=g.Checkbox({'Inverted of above checkbox'},{isChecked=O})g.Text{`isChecked: {O.value}\n`}end g.End(
)end local function F()g.CollapsingHeader{'Dynamic Styles'}do local G=g.State(0)g.SameLine()do if g.Button{
'Change Color'}.clicked()then G:set(math.random())end g.Text{'Hue: '..math.floor(G:get()*255)}r
[[Using PushConfig with a changing value, this can be done with any config field]]end g.End()g.PushConfig{TextColor=
Color3.fromHSV(G:get(),1,1)}g.Text{'Text with a unique and changable color'}g.PopConfig()end g.End()end local function G
()local H=g.State(false)g.CollapsingHeader({'Tables & Columns'},{isUncollapsed=H})if H.value==false then g.End()else g.
Tree{'Basic'}do g.SameLine()do g.Text{'Table using NextColumn syntax:'}r
[[calling Iris.NextColumn() in the inner loop,
which automatically goes to the next row at the end.]]end g.End()g.Table{
3}do for I=1,4 do for J=1,3 do g.Text{`Row: {I}, Column: {J}`}g.NextColumn()end end end g.End()g.Text{''}g.SameLine()do
g.Text{'Table using NextColumn and NextRow syntax:'}r
[[Calling Iris.NextColumn() in the inner loop and Iris.NextRow() in the outer loop,
to acehieve a visually identical result. Technically they are not the same.]]
end g.End()g.Table{3}do for I=1,4 do for J=1,3 do g.Text{`Row: {I}, Column: {J}`}g.NextColumn()end g.NextRow()end end g.
End()end g.End()g.Tree{'Headers, borders and backgrounds'}do local I,J,K,L,M=g.State(0),g.State(false),g.State(false),g.
State(true),g.State(true)g.Checkbox({'Table header row'},{isChecked=J})g.Checkbox({'Table row backgrounds'},{isChecked=K
})g.Checkbox({'Table outer border'},{isChecked=L})g.Checkbox({'Table inner borders'},{isChecked=M})g.SameLine()do g.Text
{'Cell contents'}g.RadioButton({'Text',0},{index=I})g.RadioButton({'Fill button',1},{index=I})end g.End()g.Table{3,J.
value,K.value,L.value,M.value}do g.SetHeaderColumnIndex(1)for N=0,4 do for O=1,3 do if I.value==0 then g.Text{`Cell ({O}, {
N})`}else g.Button{`Cell ({O}, {N})`,UDim2.fromScale(1,0)}end g.NextColumn()end end end g.End()end g.End()g.Tree{
'Sizing'}do local I,J=g.State(false),g.State(false)g.Checkbox({'Resizable'},{isChecked=I})g.Checkbox({
'Limit Table Width'},{isChecked=J})do g.SeparatorText{'stretch, equal'}g.Table{3,false,true,true,true,I.value}do for K=1
,3 do for L=1,3 do g.Text{'stretch'}g.NextColumn()end end end g.End()g.Table{3,false,true,true,true,I.value}do for K=1,3
do for L=1,3 do g.Text{string.rep(string.char(64+L),4*L)}g.NextColumn()end end end g.End()end do g.SeparatorText{
'stretch, proportional'}g.Table{3,false,true,true,true,I.value,false,true}do for K=1,3 do for L=1,3 do g.Text{'stretch'}
g.NextColumn()end end end g.End()g.Table{3,false,true,true,true,I.value,false,true}do for K=1,3 do for L=1,3 do g.Text{
string.rep(string.char(64+L),4*L)}g.NextColumn()end end end g.End()end do g.SeparatorText{'fixed, equal'}g.Table{3,false
,true,true,true,I.value,true,false,J.value}do for K=1,3 do for L=1,3 do g.Text{'fixed'}g.NextColumn()end end end g.End()
g.Table{3,false,true,true,true,I.value,true,false,J.value}do for K=1,3 do for L=1,3 do g.Text{string.rep(string.char(64+
L),4*L)}g.NextColumn()end end end g.End()end do g.SeparatorText{'fixed, proportional'}g.Table{3,false,true,true,true,I.
value,true,true,J.value}do for K=1,3 do for L=1,3 do g.Text{'fixed'}g.NextColumn()end end end g.End()g.Table{3,false,
true,true,true,I.value,true,true,J.value}do for K=1,3 do for L=1,3 do g.Text{string.rep(string.char(64+L),4*L)}g.
NextColumn()end end end g.End()end end g.End()g.Tree{'Resizable'}do local I,J,K,L,M,N,O,Q,R,S,T,U,V=g.State(4),g.State(3
),g.State(false),g.State(true),g.State(true),g.State(true),g.State(true),g.State(false),g.State(false),g.State(false),g.
State(false),g.State(false),g.State(table.create(10,100))g.SliderNum({'Num Columns',1,1,10},{number=I})g.SliderNum({
'Number of rows',1,0,100},{number=J})g.SameLine()do g.RadioButton({'Buttons',true},{index=K})g.RadioButton({'Text',false
},{index=K})end g.End()g.Table{3}do g.Checkbox({'Show Header Row'},{isChecked=L})g.NextColumn()g.Checkbox({
'Show Row Backgrounds'},{isChecked=M})g.NextColumn()g.Checkbox({'Show Outer Border'},{isChecked=N})g.NextColumn()g.
Checkbox({'Show Inner Border'},{isChecked=O})g.NextColumn()g.Checkbox({'Resizable'},{isChecked=Q})g.NextColumn()g.
Checkbox({'Fixed Width'},{isChecked=R})g.NextColumn()g.Checkbox({'Proportional Width'},{isChecked=S})g.NextColumn()g.
Checkbox({'Limit Table Width'},{isChecked=T})g.NextColumn()g.Checkbox({'Add extra'},{isChecked=U})g.NextColumn()end g.
End()for W=1,I.value do local X,Y,Z=if R.value==true then 1 else 0.05,if R.value==true then 2 else 0.05,if R.value==true
then 480 else 1 g.SliderNum({`Column {W} Width`,X,Y,Z},{number=g.TableState(V.value,W,function(_)V.value[W]=_ V:set(V.
value,true)return false end)})end g.PushConfig{NumColumns=I.value}g.Table({I.value,L.value,M.value,N.value,O.value,Q.
value,R.value,S.value,T.value},{widths=V})do g.SetHeaderColumnIndex(1)for W=0,J:get()do for X=1,I.value do if W==0 then
if K.value then g.Button{`H: {X}`}else g.Text{`H: {X}`}end else if K.value then g.Button{`R: {W}, C: {X}`}g.Button{
string.rep('...',X)}else g.Text{`R: {W}, C: {X}`}g.Text{string.rep('...',X)}end end g.NextColumn()end end if U.value
then g.Text{'A really long piece of text!'}end end g.End()g.PopConfig()end g.End()g.End()end end local function H()g.
CollapsingHeader{'Widget Layout'}do g.Tree{'Widget Alignment'}do g.Text{
[[Iris.SameLine has optional argument supporting horizontal and vertical alignments.]]}g.Text{
'This allows widgets to be place anywhere on the line.'}g.Separator()g.SameLine()do g.Text{
'By default child widgets will be aligned to the left.'}r
'Iris.SameLine()\n\tIris.Button({ "Button A" })\n\tIris.Button({ "Button B" })\nIris.End()'end g.End()g.SameLine()do g.
Button{'Button A'}g.Button{'Button B'}end g.End()g.SameLine()do g.Text{'But can be aligned to the center.'}r
'Iris.SameLine({ nil, nil, Enum.HorizontalAlignment.Center })\n\tIris.Button({ "Button A" })\n\tIris.Button({ "Button B" })\nIris.End()'
end g.End()g.SameLine{nil,nil,Enum.HorizontalAlignment.Center}do g.Button{'Button A'}g.Button{'Button B'}end g.End()g.
SameLine()do g.Text{'Or right.'}r
'Iris.SameLine({ nil, nil, Enum.HorizontalAlignment.Right })\n\tIris.Button({ "Button A" })\n\tIris.Button({ "Button B" })\nIris.End()'
end g.End()g.SameLine{nil,nil,Enum.HorizontalAlignment.Right}do g.Button{'Button A'}g.Button{'Button B'}end g.End()g.
Separator()g.SameLine()do g.Text{'You can also specify the padding.'}r
'Iris.SameLine({ 0, nil, Enum.HorizontalAlignment.Center })\n\tIris.Button({ "Button A" })\n\tIris.Button({ "Button B" })\nIris.End()'
end g.End()g.SameLine{0,nil,Enum.HorizontalAlignment.Center}do g.Button{'Button A'}g.Button{'Button B'}end g.End()end g.
End()g.Tree{'Widget Sizing'}do g.Text{'Nearly all widgets are the minimum size of the content.'}g.Text{
[[For example, text and button widgets will be the size of the text labels.]]}g.Text{
[[Some widgets, such as the Image and Button have Size arguments will will set the size of them.]]}g.Separator()s(
'The button takes up the full screen-width.','Iris.Button({ "Button", UDim2.fromScale(1, 0) })')g.Button{'Button',UDim2.
fromScale(1,0)}s('The button takes up half the screen-width.','Iris.Button({ "Button", UDim2.fromScale(0.5, 0) })')g.
Button{'Button',UDim2.fromScale(0.5,0)}s([[Combining with SameLine, the buttons can fill the screen width.]],
'The button will still be larger that the text size.')local I=g.State(2)g.SliderNum({'Number of Buttons',1,1,8},{number=
I})g.SameLine{0,nil,Enum.HorizontalAlignment.Center}do for J=1,I.value do g.Button{`Button {J}`,UDim2.fromScale(1/I.
value,0)}end end g.End()end g.End()g.Tree{'Content Width'}do local I,J=g.State(50),g.State(Enum.Axis.X)g.Text{
[[The Content Width is a size property which determines the width of input fields.]]}g.SameLine()do g.Text{
'By default the value is UDim.new(0.65, 0)'}r
[[This is the default value from Dear ImGui.
It is 65% of the window width.]]end g.End()g.Text{
[[This works well, but sometimes we know how wide elements are going to be and want to maximise the space.]]}g.Text{
'Therefore, we can use Iris.PushConfig() to change the width'}g.Separator()g.SameLine()do g.Text{
'Content Width = 150 pixels'}r'UDim.new(0, 150)'end g.End()g.PushConfig{ContentWidth=UDim.new(0,150)}g.DragNum({'number'
,1,0,100},{number=I})g.InputEnum({'axis'},{index=J},Enum.Axis)g.PopConfig()g.SameLine()do g.Text{
'Content Width = 50% window width'}r'UDim.new(0.5, 0)'end g.End()g.PushConfig{ContentWidth=UDim.new(0.5,0)}g.DragNum({
'number',1,0,100},{number=I})g.InputEnum({'axis'},{index=J},Enum.Axis)g.PopConfig()g.SameLine()do g.Text{
'Content Width = -150 pixels from the right side'}r'UDim.new(1, -150)'end g.End()g.PushConfig{ContentWidth=UDim.new(1,-
150)}g.DragNum({'number',1,0,100},{number=I})g.InputEnum({'axis'},{index=J},Enum.Axis)g.PopConfig()end g.End()g.Tree{
'Content Height'}do local I,J,K,L,M=g.State'a single line',g.State(50),g.State(Enum.Axis.X),g.State(0),math.clamp((math.
abs((os.clock()*15)%100-50))-7.5,0,35)/35 L:set(M)g.Text{
[[The Content Height is a size property that determines the minimum size of certain widgets.]]}g.Text{
[[By default the value is UDim.new(0, 0), so there is no minimum height.]]}g.Text{
'We use Iris.PushConfig() to change this value.'}g.Separator()g.SameLine()do g.Text{'Content Height = 0 pixels'}r
'UDim.new(0, 0)'end g.End()g.InputText({'text'},{text=I})g.ProgressBar({'progress'},{progress=L})g.DragNum({'number',1,0
,100},{number=J})g.ComboEnum({'axis'},{index=K},Enum.Axis)g.SameLine()do g.Text{'Content Height = 60 pixels'}r
'UDim.new(0, 60)'end g.End()g.PushConfig{ContentHeight=UDim.new(0,60)}g.InputText({'text',nil,nil,true},{text=I})g.
ProgressBar({'progress'},{progress=L})g.DragNum({'number',1,0,100},{number=J})g.ComboEnum({'axis'},{index=K},Enum.Axis)g
.PopConfig()g.Text{[[This property can be used to force the height of a text box.]]}g.Text{
'Just make sure you enable the MultiLine argument.'}end g.End()end g.End()end local function I()g.PushConfig{ItemWidth=
UDim.new(0,150)}g.SameLine()do g.TextWrapped{'Windowless widgets'}r
[[Widgets which are placed outside of a window will appear on the top left side of the screen.]]end g.End()g.Button{}g.
Tree{}do g.InputText{}end g.End()g.PopConfig()end return function()local J,K,L,M,N,O,Q,R,S=g.State(false),g.State(false)
,g.State(false),g.State(true),g.State(false),g.State(false),g.State(false),g.State(false),g.State(false)if h.value==
false then g.Checkbox({'Open main window'},{isChecked=h})return end debug.profilebegin'Iris/Demo/Window'local T=g.
Window({[g.Args.Window.Title]='Iris Demo Window',[g.Args.Window.NoTitleBar]=J.value,[g.Args.Window.NoBackground]=K.value
,[g.Args.Window.NoCollapse]=L.value,[g.Args.Window.NoClose]=M.value,[g.Args.Window.NoMove]=N.value,[g.Args.Window.
NoScrollbar]=O.value,[g.Args.Window.NoResize]=Q.value,[g.Args.Window.NoNav]=R.value,[g.Args.Window.NoMenu]=S.value},{
size=g.State(Vector2.new(600,550)),position=g.State(Vector2.new(100,25)),isOpened=h})if T.state.isUncollapsed.value and
T.state.isOpened.value then debug.profilebegin'Iris/Demo/MenuBar'A()debug.profileend()g.Text{'Iris says hello. ('..g.
Internal._version..')'}debug.profilebegin'Iris/Demo/Options'g.CollapsingHeader{'Window Options'}do g.Table{3,false,false
,false}do g.Checkbox({'NoTitleBar'},{isChecked=J})g.NextColumn()g.Checkbox({'NoBackground'},{isChecked=K})g.NextColumn()
g.Checkbox({'NoCollapse'},{isChecked=L})g.NextColumn()g.Checkbox({'NoClose'},{isChecked=M})g.NextColumn()g.Checkbox({
'NoMove'},{isChecked=N})g.NextColumn()g.Checkbox({'NoScrollbar'},{isChecked=O})g.NextColumn()g.Checkbox({'NoResize'},{
isChecked=Q})g.NextColumn()g.Checkbox({'NoNav'},{isChecked=R})g.NextColumn()g.Checkbox({'NoMenu'},{isChecked=S})g.
NextColumn()end g.End()end g.End()debug.profileend()debug.profilebegin'Iris/Demo/Events'D()debug.profileend()debug.
profilebegin'Iris/Demo/States'E()debug.profileend()debug.profilebegin'Iris/Demo/Recursive'g.CollapsingHeader{
'Recursive Tree'}v()g.End()debug.profileend()debug.profilebegin'Iris/Demo/Style'F()debug.profileend()g.Separator()debug.
profilebegin'Iris/Demo/Widgets'g.CollapsingHeader{'Widgets'}do for U,V in u do debug.profilebegin(`Iris/Demo/Widgets/{V}`
)t[V]()debug.profileend()end end g.End()debug.profileend()debug.profilebegin'Iris/Demo/Tables'G()debug.profileend()debug
.profilebegin'Iris/Demo/Layout'H()debug.profileend()g.CollapsingHeader{'Background'}do g.Checkbox({
'Show background colour'},{isChecked=o})g.InputColor4({'Background colour'},{color=p,transparency=q})end g.End()end g.
End()debug.profileend()if i.value then w(i)end if j.value then x()end if n.value then y()end if k.value then C()end if l
.value then I()end if m.value then B()end return T end end end)()end,function()local b,c,d=a(9)local e return(function(
...)local f,g=d(c.Parent.Types),{}::Types.WidgetUtility return function(h:f.Internal)g.GuiService=game:GetService
'GuiService'g.RunService=game:GetService'RunService'g.UserInputService=game:GetService'UserInputService'g.
ContextActionService=game:GetService'ContextActionService'g.TextService=game:GetService'TextService'g.ICONS={
BLANK_SQUARE='rbxassetid://83265623867126',RIGHT_POINTING_TRIANGLE='rbxassetid://105541346271951',DOWN_POINTING_TRIANGLE
='rbxassetid://95465797476827',MULTIPLICATION_SIGN='rbxassetid://133890060015237',BOTTOM_RIGHT_CORNER=
'rbxassetid://125737344915000',CHECKMARK='rbxassetid://109638815494221',BORDER='rbxassetid://133803690460269',
ALPHA_BACKGROUND_TEXTURE='rbxassetid://114090016039876',UNKNOWN_TEXTURE='rbxassetid://95045813476061'}g.IS_STUDIO=g.
RunService:IsStudio()function g.getTime()if g.IS_STUDIO then return os.clock()else return time()end end g.GuiOffset=if h
._config.IgnoreGuiInset then-g.GuiService:GetGuiInset()else Vector2.zero g.MouseOffset=if h._config.IgnoreGuiInset then
Vector2.zero else g.GuiService:GetGuiInset()local i:RBXScriptConnection i=g.GuiService:GetPropertyChangedSignal
'TopbarInset':Once(function()g.MouseOffset=if h._config.IgnoreGuiInset then Vector2.zero else g.GuiService:GetGuiInset()
g.GuiOffset=if h._config.IgnoreGuiInset then-g.GuiService:GetGuiInset()else Vector2.zero i:Disconnect()end)task.delay(5,
function()i:Disconnect()end)function g.getMouseLocation()return g.UserInputService:GetMouseLocation()-g.MouseOffset end
function g.isPosInsideRect(j:Vector2,k:Vector2,l:Vector2)return j.X>=k.X and j.X<=l.X and j.Y>=k.Y and j.Y<=l.Y end
function g.findBestWindowPosForPopup(j:Vector2,k:Vector2,l:Vector2,m:Vector2)local n=20 if j.X+k.X+n>m.X then if j.Y+k.Y
+n>m.Y then j+=Vector2.new(0,-(n+k.Y))else j+=Vector2.new(0,n)end else j+=Vector2.new(n)end return Vector2.new(math.max(
math.min(j.X+k.X,m.X)-k.X,l.X),math.max(math.min(j.Y+k.Y,m.Y)-k.Y,l.Y))end function g.getScreenSizeForWindow(j:f.Widget)
if j.Instance:IsA'GuiBase2d'then return j.Instance.AbsoluteSize else local k=j.Instance.Parent if k:IsA'GuiBase2d'then
return k.AbsoluteSize else if k.Parent:IsA'GuiBase2d'then return k.AbsoluteSize else return workspace.CurrentCamera.
ViewportSize end end end end function g.extend(j:f.WidgetClass,k:f.WidgetClass):f.WidgetClass local l=table.clone(j)for
m,n in k do l[m]=n end return l end function g.UIPadding(j:GuiObject,k:Vector2)local l=Instance.new'UIPadding'l.
PaddingLeft=UDim.new(0,k.X)l.PaddingRight=UDim.new(0,k.X)l.PaddingTop=UDim.new(0,k.Y)l.PaddingBottom=UDim.new(0,k.Y)l.
Parent=j return l end function g.UIListLayout(j:GuiObject,k:Enum.FillDirection,l:UDim)local m=Instance.new'UIListLayout'
m.SortOrder=Enum.SortOrder.LayoutOrder m.Padding=l m.FillDirection=k m.Parent=j return m end function g.UIStroke(j:
GuiObject,k:number,l:Color3,m:number)local n=Instance.new'UIStroke'n.Thickness=k n.Color=l n.Transparency=m n.
ApplyStrokeMode=Enum.ApplyStrokeMode.Border n.LineJoinMode=Enum.LineJoinMode.Round n.Parent=j return n end function g.
UICorner(j:GuiObject,k:number?)local l=Instance.new'UICorner'l.CornerRadius=UDim.new(k and 0 or 1,k or 0)l.Parent=j
return l end function g.UISizeConstraint(j:GuiObject,k:Vector2?,l:Vector2?)local m=Instance.new'UISizeConstraint'm.
MinSize=k or m.MinSize m.MaxSize=l or m.MaxSize m.Parent=j return m end function g.applyTextStyle(j:TextLabel&TextButton
&TextBox)j.FontFace=h._config.TextFont j.TextSize=h._config.TextSize j.TextColor3=h._config.TextColor j.TextTransparency
=h._config.TextTransparency j.TextXAlignment=Enum.TextXAlignment.Left j.TextYAlignment=Enum.TextYAlignment.Center j.
RichText=h._config.RichText j.TextWrapped=h._config.TextWrapped j.AutoLocalize=false end function g.
applyInteractionHighlights(j:string,k:GuiButton,l:GuiObject,m:{[string]:any})local n=false g.applyMouseEnter(k,function(
)l[j..'Color3']=m.HoveredColor l[j..'Transparency']=m.HoveredTransparency n=false end)g.applyMouseLeave(k,function()l[j
..'Color3']=m.Color l[j..'Transparency']=m.Transparency n=true end)g.applyInputBegan(k,function(o:InputObject)if not(o.
UserInputType==Enum.UserInputType.MouseButton1 or o.UserInputType==Enum.UserInputType.Gamepad1)then return end l[j..
'Color3']=m.ActiveColor l[j..'Transparency']=m.ActiveTransparency end)g.applyInputEnded(k,function(o:InputObject)if not(
o.UserInputType==Enum.UserInputType.MouseButton1 or o.UserInputType==Enum.UserInputType.Gamepad1)or n then return end if
o.UserInputType==Enum.UserInputType.MouseButton1 then l[j..'Color3']=m.HoveredColor l[j..'Transparency']=m.
HoveredTransparency end if o.UserInputType==Enum.UserInputType.Gamepad1 then l[j..'Color3']=m.Color l[j..'Transparency']
=m.Transparency end end)k.SelectionImageObject=h.SelectionImageObject end function g.
applyInteractionHighlightsWithMultiHighlightee(j:string,k:GuiButton,l:{{GuiObject|{[string]:Color3|number}}})local m=
false g.applyMouseEnter(k,function()for n,o in l do o[1][j..'Color3']=o[2].HoveredColor o[1][j..'Transparency']=o[2].
HoveredTransparency m=false end end)g.applyMouseLeave(k,function()for n,o in l do o[1][j..'Color3']=o[2].Color o[1][j..
'Transparency']=o[2].Transparency m=true end end)g.applyInputBegan(k,function(n:InputObject)if not(n.UserInputType==Enum
.UserInputType.MouseButton1 or n.UserInputType==Enum.UserInputType.Gamepad1)then return end for o,p in l do p[1][j..
'Color3']=p[2].ActiveColor p[1][j..'Transparency']=p[2].ActiveTransparency end end)g.applyInputEnded(k,function(n:
InputObject)if not(n.UserInputType==Enum.UserInputType.MouseButton1 or n.UserInputType==Enum.UserInputType.Gamepad1)or m
then return end for o,p in l do if n.UserInputType==Enum.UserInputType.MouseButton1 then p[1][j..'Color3']=p[2].
HoveredColor p[1][j..'Transparency']=p[2].HoveredTransparency end if n.UserInputType==Enum.UserInputType.Gamepad1 then p
[1][j..'Color3']=p[2].Color p[1][j..'Transparency']=p[2].Transparency end end end)k.SelectionImageObject=h.
SelectionImageObject end function g.applyFrameStyle(j:GuiObject,k:boolean?,l:boolean?)local m,n=h._config.
FrameBorderSize,h._config.FrameRounding j.BorderSizePixel=0 if m>0 then g.UIStroke(j,m,h._config.BorderColor,h._config.
BorderTransparency)end if n>0 and not l then g.UICorner(j,n)end if not k then g.UIPadding(j,h._config.FramePadding)end
end function g.applyButtonClick(j:GuiButton,k:()->())j.MouseButton1Click:Connect(function()k()end)end function g.
applyButtonDown(j:GuiButton,k:(x:number,y:number)->())j.MouseButton1Down:Connect(function(l:number,m:number)local n=
Vector2.new(l,m)-g.MouseOffset k(n.X,n.Y)end)end function g.applyMouseEnter(j:GuiObject,k:(x:number,y:number)->())j.
MouseEnter:Connect(function(l:number,m:number)local n=Vector2.new(l,m)-g.MouseOffset k(n.X,n.Y)end)end function g.
applyMouseMoved(j:GuiObject,k:(x:number,y:number)->())j.MouseMoved:Connect(function(l:number,m:number)local n=Vector2.
new(l,m)-g.MouseOffset k(n.X,n.Y)end)end function g.applyMouseLeave(j:GuiObject,k:(x:number,y:number)->())j.MouseLeave:
Connect(function(l:number,m:number)local n=Vector2.new(l,m)-g.MouseOffset k(n.X,n.Y)end)end function g.applyInputBegan(j
:GuiButton,k:(input:InputObject)->())j.InputBegan:Connect(function(...)k(...)end)end function g.applyInputEnded(j:
GuiButton,k:(input:InputObject)->())j.InputEnded:Connect(function(...)k(...)end)end function g.discardState(j:f.
StateWidget)for k,l in j.state do l.ConnectedWidgets[j.ID]=nil end end function g.registerEvent(j:string,k:(...any)->())
table.insert(h._initFunctions,function()table.insert(h._connections,g.UserInputService[j]:Connect(k))end)end g.EVENTS={
hover=function(j:(thisWidget:f.Widget)->GuiObject)return{Init=function(k:f.Widget&f.Hovered)local l=j(k)g.
applyMouseEnter(l,function()k.isHoveredEvent=true end)g.applyMouseLeave(l,function()k.isHoveredEvent=false end)k.
isHoveredEvent=false end,Get=function(k:f.Widget&f.Hovered)return k.isHoveredEvent end}end,click=function(j:(thisWidget:
f.Widget)->GuiButton)return{Init=function(k:f.Widget&f.Clicked)local l=j(k)k.lastClickedTick=-1 g.applyButtonClick(l,
function()k.lastClickedTick=h._cycleTick+1 end)end,Get=function(k:f.Widget&f.Clicked)return k.lastClickedTick==h.
_cycleTick end}end,rightClick=function(j:(thisWidget:f.Widget)->GuiButton)return{Init=function(k:f.Widget&f.RightClicked
)local l=j(k)k.lastRightClickedTick=-1 l.MouseButton2Click:Connect(function()k.lastRightClickedTick=h._cycleTick+1 end)
end,Get=function(k:f.Widget&f.RightClicked)return k.lastRightClickedTick==h._cycleTick end}end,doubleClick=function(j:(
thisWidget:f.Widget)->GuiButton)return{Init=function(k:f.Widget&f.DoubleClicked)local l=j(k)k.lastClickedTime=-1 k.
lastClickedPosition=Vector2.zero k.lastDoubleClickedTick=-1 g.applyButtonDown(l,function(m:number,n:number)local o=g.
getTime()local p=o-k.lastClickedTime<h._config.MouseDoubleClickTime if p and(Vector2.new(m,n)-k.lastClickedPosition).
Magnitude<h._config.MouseDoubleClickMaxDist then k.lastDoubleClickedTick=h._cycleTick+1 else k.lastClickedTime=o k.
lastClickedPosition=Vector2.new(m,n)end end)end,Get=function(k:f.Widget&f.DoubleClicked)return k.lastDoubleClickedTick==
h._cycleTick end}end,ctrlClick=function(j:(thisWidget:f.Widget)->GuiButton)return{Init=function(k:f.Widget&f.CtrlClicked
)local l=j(k)k.lastCtrlClickedTick=-1 g.applyButtonClick(l,function()if g.UserInputService:IsKeyDown(Enum.KeyCode.
LeftControl)or g.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)then k.lastCtrlClickedTick=h._cycleTick+1 end end)
end,Get=function(k:f.Widget&f.CtrlClicked)return k.lastCtrlClickedTick==h._cycleTick end}end}h._utility=g d(c.Root)(h,g)
d(c.Window)(h,g)d(c.Menu)(h,g)d(c.Format)(h,g)d(c.Text)(h,g)d(c.Button)(h,g)d(c.Checkbox)(h,g)d(c.RadioButton)(h,g)d(c.
Image)(h,g)d(c.Tree)(h,g)d(c.Tab)(h,g)d(c.Input)(h,g)d(c.Combo)(h,g)d(c.Plot)(h,g)d(c.Table)(h,g)end end)()end,function(
)local b,c,d=a(10)local e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.
WidgetUtility)local i={hasState=false,hasChildren=false,Args={Text=1,Size=2},Events={clicked=h.EVENTS.click(function(i:f
.Widget)return i.Instance end),rightClicked=h.EVENTS.rightClick(function(i:f.Widget)return i.Instance end),doubleClicked
=h.EVENTS.doubleClick(function(i:f.Widget)return i.Instance end),ctrlClicked=h.EVENTS.ctrlClick(function(i:f.Widget)
return i.Instance end),hovered=h.EVENTS.hover(function(i:f.Widget)return i.Instance end)},Generate=function(i:f.Button)
local j=Instance.new'TextButton'j.AutomaticSize=Enum.AutomaticSize.XY j.Size=UDim2.fromOffset(0,0)j.BackgroundColor3=g.
_config.ButtonColor j.BackgroundTransparency=g._config.ButtonTransparency j.AutoButtonColor=false h.applyTextStyle(j)j.
TextXAlignment=Enum.TextXAlignment.Center h.applyFrameStyle(j)h.applyInteractionHighlights('Background',j,j,{Color=g.
_config.ButtonColor,Transparency=g._config.ButtonTransparency,HoveredColor=g._config.ButtonHoveredColor,
HoveredTransparency=g._config.ButtonHoveredTransparency,ActiveColor=g._config.ButtonActiveColor,ActiveTransparency=g.
_config.ButtonActiveTransparency})return j end,Update=function(i:f.Button)local j=i.Instance::TextButton j.Text=i.
arguments.Text or'Button'j.Size=i.arguments.Size or UDim2.fromOffset(0,0)end,Discard=function(i:f.Button)i.Instance:
Destroy()end}::f.WidgetClass h.abstractButton=i g.WidgetConstructor('Button',h.extend(i,{Generate=function(j:f.Button)
local k=i.Generate(j)k.Name='Iris_Button'return k end}::f.WidgetClass))g.WidgetConstructor('SmallButton',h.extend(i,{
Generate=function(j:f.Button)local k=i.Generate(j)k.Name='Iris_SmallButton'local l:UIPadding=k.UIPadding l.PaddingLeft=
UDim.new(0,2)l.PaddingRight=UDim.new(0,2)l.PaddingTop=UDim.new(0,0)l.PaddingBottom=UDim.new(0,0)return k end}::f.
WidgetClass))end end)()end,function()local b,c,d=a(11)local e return(function(...)local f=d(c.Parent.Parent.Types)return
function(g:f.Internal,h:f.WidgetUtility)g.WidgetConstructor('Checkbox',{hasState=true,hasChildren=false,Args={Text=1},
Events={checked={Init=function(i:f.Checkbox)end,Get=function(i:f.Checkbox)return i.lastCheckedTick==g._cycleTick end},
unchecked={Init=function(i:f.Checkbox)end,Get=function(i:f.Checkbox)return i.lastUncheckedTick==g._cycleTick end},
hovered=h.EVENTS.hover(function(i:f.Widget)return i.Instance end)},Generate=function(i:f.Checkbox)local j=Instance.new
'TextButton'j.Name='Iris_Checkbox'j.AutomaticSize=Enum.AutomaticSize.XY j.Size=UDim2.fromOffset(0,0)j.
BackgroundTransparency=1 j.BorderSizePixel=0 j.Text=''j.AutoButtonColor=false h.UIListLayout(j,Enum.FillDirection.
Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local k,l=g._config
.TextSize+2*g._config.FramePadding.Y,Instance.new'Frame'l.Name='Box'l.Size=UDim2.fromOffset(k,k)l.BackgroundColor3=g.
_config.FrameBgColor l.BackgroundTransparency=g._config.FrameBgTransparency h.applyFrameStyle(l,true)h.UIPadding(l,
Vector2.new(math.floor(k/10),math.floor(k/10)))h.applyInteractionHighlights('Background',j,l,{Color=g._config.
FrameBgColor,Transparency=g._config.FrameBgTransparency,HoveredColor=g._config.FrameBgHoveredColor,HoveredTransparency=g
._config.FrameBgHoveredTransparency,ActiveColor=g._config.FrameBgActiveColor,ActiveTransparency=g._config.
FrameBgActiveTransparency})l.Parent=j local m=Instance.new'ImageLabel'm.Name='Checkmark'm.Size=UDim2.fromScale(1,1)m.
BackgroundTransparency=1 m.Image=h.ICONS.CHECKMARK m.ImageColor3=g._config.CheckMarkColor m.ImageTransparency=1 m.
ScaleType=Enum.ScaleType.Fit m.Parent=l h.applyButtonClick(j,function()i.state.isChecked:set(not i.state.isChecked.value
)end)local n=Instance.new'TextLabel'n.Name='TextLabel'n.AutomaticSize=Enum.AutomaticSize.XY n.BackgroundTransparency=1 n
.BorderSizePixel=0 n.LayoutOrder=1 h.applyTextStyle(n)n.Parent=j return j end,GenerateState=function(i:f.Checkbox)if i.
state.isChecked==nil then i.state.isChecked=g._widgetState(i,'checked',false)end end,Update=function(i:f.Checkbox)local
j=i.Instance::TextButton j.TextLabel.Text=i.arguments.Text or'Checkbox'end,UpdateState=function(i:f.Checkbox)local j=i.
Instance::TextButton local k=j.Box::Frame local l:ImageLabel=k.Checkmark if i.state.isChecked.value then l.
ImageTransparency=g._config.CheckMarkTransparency i.lastCheckedTick=g._cycleTick+1 else l.ImageTransparency=1 i.
lastUncheckedTick=g._cycleTick+1 end end,Discard=function(i:f.Checkbox)i.Instance:Destroy()h.discardState(i)end}::f.
WidgetClass)end end)()end,function()local b,c,d=a(12)local e return(function(...)local f=d(c.Parent.Parent.Types)return
function(g:f.Internal,h:f.WidgetUtility)g.WidgetConstructor('Selectable',{hasState=true,hasChildren=false,Args={Text=1,
Index=2,NoClick=3},Events={selected={Init=function(i:f.Selectable)end,Get=function(i:f.Selectable)return i.
lastSelectedTick==g._cycleTick end},unselected={Init=function(i:f.Selectable)end,Get=function(i:f.Selectable)return i.
lastUnselectedTick==g._cycleTick end},active={Init=function(i:f.Selectable)end,Get=function(i:f.Selectable)return i.
state.index.value==i.arguments.Index end},clicked=h.EVENTS.click(function(i:f.Widget)local j=i.Instance::Frame return j.
SelectableButton end),rightClicked=h.EVENTS.rightClick(function(i:f.Widget)local j=i.Instance::Frame return j.
SelectableButton end),doubleClicked=h.EVENTS.doubleClick(function(i:f.Widget)local j=i.Instance::Frame return j.
SelectableButton end),ctrlClicked=h.EVENTS.ctrlClick(function(i:f.Widget)local j=i.Instance::Frame return j.
SelectableButton end),hovered=h.EVENTS.hover(function(i:f.Widget)local j=i.Instance::Frame return j.SelectableButton end
)},Generate=function(i:f.Selectable)local j=Instance.new'Frame'j.Name='Iris_Selectable'j.Size=UDim2.new(g._config.
ItemWidth,UDim.new(0,g._config.TextSize+2*g._config.FramePadding.Y-g._config.ItemSpacing.Y))j.BackgroundTransparency=1 j
.BorderSizePixel=0 local k=Instance.new'TextButton'k.Name='SelectableButton'k.Size=UDim2.new(1,0,0,g._config.TextSize+2*
g._config.FramePadding.Y)k.Position=UDim2.fromOffset(0,-bit32.rshift(g._config.ItemSpacing.Y,1))k.BackgroundColor3=g.
_config.HeaderColor k.ClipsDescendants=true h.applyFrameStyle(k)h.applyTextStyle(k)h.UISizeConstraint(k,Vector2.xAxis)i.
ButtonColors={Color=g._config.HeaderColor,Transparency=1,HoveredColor=g._config.HeaderHoveredColor,HoveredTransparency=g
._config.HeaderHoveredTransparency,ActiveColor=g._config.HeaderActiveColor,ActiveTransparency=g._config.
HeaderActiveTransparency}h.applyInteractionHighlights('Background',k,k,i.ButtonColors)h.applyButtonClick(k,function()if
i.arguments.NoClick~=true then if type(i.state.index.value)=='boolean'then i.state.index:set(not i.state.index.value)
else i.state.index:set(i.arguments.Index)end end end)k.Parent=j return j end,GenerateState=function(i:f.Selectable)if i.
state.index==nil then if i.arguments.Index~=nil then error(
[[A shared state index is required for Iris.Selectables() with an Index argument.]],5)end i.state.index=g._widgetState(i
,'index',false)end end,Update=function(i:f.Selectable)local j=i.Instance::Frame local k:TextButton=j.SelectableButton k.
Text=i.arguments.Text or'Selectable'end,UpdateState=function(i:f.Selectable)local j=i.Instance::Frame local k:TextButton
=j.SelectableButton if i.state.index.value==i.arguments.Index or i.state.index.value==true then i.ButtonColors.
Transparency=g._config.HeaderTransparency k.BackgroundTransparency=g._config.HeaderTransparency i.lastSelectedTick=g.
_cycleTick+1 else i.ButtonColors.Transparency=1 k.BackgroundTransparency=1 i.lastUnselectedTick=g._cycleTick+1 end end,
Discard=function(i:f.Selectable)i.Instance:Destroy()h.discardState(i)end}::f.WidgetClass)local i,j,k,l:f.Combo?=false,-1
,0 local function m(n:f.Combo)local o=n.Instance::Frame local p,q=o.PreviewContainer::TextButton,n.ChildContainer::
ScrollingFrame local r,s,t,u:Vector2,v=p.AbsolutePosition-h.GuiOffset,p.AbsoluteSize,g._config.PopupBorderSize,q.Parent.
AbsoluteSize,n.UIListLayout.AbsoluteContentSize.Y k=v local w,x,y,z=v+2*g._config.WindowPadding.Y,r.X,r.Y+s.Y+t,Vector2.
zero local A=u.Y-y if w>A and y>(u.Y/2)then y=r.Y-t z=Vector2.yAxis A=y end q.AnchorPoint=z q.Position=UDim2.fromOffset(
x,y)local B=math.min(w,A)q.Size=UDim2.fromOffset(p.AbsoluteSize.X,B)end table.insert(g._postCycleCallbacks,function()if
i and l then local n=l.UIListLayout.AbsoluteContentSize.Y if n~=k then m(l)end end end)local function n(o:InputObject)if
not g._started then return end if o.UserInputType~=Enum.UserInputType.MouseButton1 and o.UserInputType~=Enum.
UserInputType.MouseButton2 and o.UserInputType~=Enum.UserInputType.Touch and o.UserInputType~=Enum.UserInputType.
MouseWheel then return end if i==false or not l then return end if j==g._cycleTick then return end local p,q=h.
getMouseLocation(),l.Instance::Frame local r:TextButton,s=q.PreviewContainer,l.ChildContainer local t,u=r.
AbsolutePosition-h.GuiOffset,r.AbsolutePosition-h.GuiOffset+r.AbsoluteSize if h.isPosInsideRect(p,t,u)then return end t=
s.AbsolutePosition-h.GuiOffset u=s.AbsolutePosition-h.GuiOffset+s.AbsoluteSize if h.isPosInsideRect(p,t,u)then return
end l.state.isOpened:set(false)end h.registerEvent('InputBegan',n)h.registerEvent('InputChanged',n)g.WidgetConstructor(
'Combo',{hasState=true,hasChildren=true,Args={Text=1,NoButton=2,NoPreview=3},Events={opened={Init=function(o:f.Combo)end
,Get=function(o:f.Combo)return o.lastOpenedTick==g._cycleTick end},closed={Init=function(o:f.Combo)end,Get=function(o:f.
Combo)return o.lastClosedTick==g._cycleTick end},changed={Init=function(o:f.Combo)end,Get=function(o:f.Combo)return o.
lastChangedTick==g._cycleTick end},clicked=h.EVENTS.click(function(o:f.Widget)local p=o.Instance::Frame return p.
PreviewContainer end),hovered=h.EVENTS.hover(function(o:f.Widget)return o.Instance end)},Generate=function(o:f.Combo)
local p,q=g._config.TextSize+2*g._config.FramePadding.Y,Instance.new'Frame'q.Name='Iris_Combo'q.AutomaticSize=Enum.
AutomaticSize.Y q.Size=UDim2.new(g._config.ItemWidth,UDim.new())q.BackgroundTransparency=1 q.BorderSizePixel=0 h.
UIListLayout(q,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.
VerticalAlignment.Center local r=Instance.new'TextButton'r.Name='PreviewContainer'r.AutomaticSize=Enum.AutomaticSize.Y r
.Size=UDim2.new(g._config.ContentWidth,UDim.new(0,0))r.BackgroundTransparency=1 r.Text=''r.AutoButtonColor=false r.
ZIndex=2 h.applyFrameStyle(r,true)h.UIListLayout(r,Enum.FillDirection.Horizontal,UDim.new(0,0))h.UISizeConstraint(r,
Vector2.new(p))r.Parent=q local s=Instance.new'TextLabel's.Name='PreviewLabel's.AutomaticSize=Enum.AutomaticSize.Y s.
Size=UDim2.new(UDim.new(1,0),g._config.ContentHeight)s.BackgroundColor3=g._config.FrameBgColor s.BackgroundTransparency=
g._config.FrameBgTransparency s.BorderSizePixel=0 s.ClipsDescendants=true h.applyTextStyle(s)h.UIPadding(s,g._config.
FramePadding)s.Parent=r local t=Instance.new'TextLabel't.Name='DropdownButton't.Size=UDim2.new(0,p,g._config.
ContentHeight.Scale,math.max(g._config.ContentHeight.Offset,p))t.BackgroundColor3=g._config.ButtonColor t.
BackgroundTransparency=g._config.ButtonTransparency t.BorderSizePixel=0 t.Text=''local u=math.round(p*0.2)local v,w=p-2*
u,Instance.new'ImageLabel'w.Name='Dropdown'w.AnchorPoint=Vector2.new(0.5,0.5)w.Size=UDim2.fromOffset(v,v)w.Position=
UDim2.fromScale(0.5,0.5)w.BackgroundTransparency=1 w.BorderSizePixel=0 w.ImageColor3=g._config.TextColor w.
ImageTransparency=g._config.TextTransparency w.Parent=t t.Parent=r h.applyInteractionHighlightsWithMultiHighlightee(
'Background',r,{{s,{Color=g._config.FrameBgColor,Transparency=g._config.FrameBgTransparency,HoveredColor=g._config.
FrameBgHoveredColor,HoveredTransparency=g._config.FrameBgHoveredTransparency,ActiveColor=g._config.FrameBgActiveColor,
ActiveTransparency=g._config.FrameBgActiveTransparency}},{t,{Color=g._config.ButtonColor,Transparency=g._config.
ButtonTransparency,HoveredColor=g._config.ButtonHoveredColor,HoveredTransparency=g._config.ButtonHoveredTransparency,
ActiveColor=g._config.ButtonHoveredColor,ActiveTransparency=g._config.ButtonHoveredTransparency}}})h.applyButtonClick(r,
function()if i and l~=o then return end o.state.isOpened:set(not o.state.isOpened.value)end)local x=Instance.new
'TextLabel'x.Name='TextLabel'x.AutomaticSize=Enum.AutomaticSize.X x.Size=UDim2.fromOffset(0,p)x.BackgroundTransparency=1
x.BorderSizePixel=0 h.applyTextStyle(x)x.Parent=q local y=Instance.new'ScrollingFrame'y.Name='ComboContainer'y.
BackgroundColor3=g._config.PopupBgColor y.BackgroundTransparency=g._config.PopupBgTransparency y.BorderSizePixel=0 y.
AutomaticCanvasSize=Enum.AutomaticSize.Y y.ScrollBarImageTransparency=g._config.ScrollbarGrabTransparency y.
ScrollBarImageColor3=g._config.ScrollbarGrabColor y.ScrollBarThickness=g._config.ScrollbarSize y.CanvasSize=UDim2.
fromScale(0,0)y.VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar y.TopImage=h.ICONS.BLANK_SQUARE y.MidImage=h.ICONS.
BLANK_SQUARE y.BottomImage=h.ICONS.BLANK_SQUARE y.ClipsDescendants=true h.UIStroke(y,g._config.WindowBorderSize,g.
_config.BorderColor,g._config.BorderTransparency)h.UIPadding(y,Vector2.new(2,g._config.WindowPadding.Y))h.
UISizeConstraint(y,Vector2.new(100))local z=h.UIListLayout(y,Enum.FillDirection.Vertical,UDim.new(0,g._config.
ItemSpacing.Y))z.VerticalAlignment=Enum.VerticalAlignment.Top local A=g._rootInstance and g._rootInstance:WaitForChild
'PopupScreenGui'::GuiObject y.Parent=A o.ChildContainer=y o.UIListLayout=z return q end,GenerateState=function(o:f.Combo
)if o.state.index==nil then o.state.index=g._widgetState(o,'index','No Selection')end if o.state.isOpened==nil then o.
state.isOpened=g._widgetState(o,'isOpened',false)end o.state.index:onChange(function()o.lastChangedTick=g._cycleTick+1
if o.state.isOpened.value then o.state.isOpened:set(false)end end)end,Update=function(o:f.Combo)local p=o.Instance::
Frame local q=p.PreviewContainer::TextButton local r:TextLabel,s:TextLabel,t:TextLabel=q.PreviewLabel,q.DropdownButton,p
.TextLabel t.Text=o.arguments.Text or'Combo'if o.arguments.NoButton then s.Visible=false r.Size=UDim2.new(UDim.new(1,0),
r.Size.Height)else s.Visible=true local u=g._config.TextSize+2*g._config.FramePadding.Y r.Size=UDim2.new(UDim.new(1,-u),
r.Size.Height)end if o.arguments.NoPreview then r.Visible=false q.Size=UDim2.new(0,0,0,0)q.AutomaticSize=Enum.
AutomaticSize.XY else r.Visible=true q.Size=UDim2.new(g._config.ContentWidth,g._config.ContentHeight)q.AutomaticSize=
Enum.AutomaticSize.Y end end,UpdateState=function(o:f.Combo)local p,q=o.Instance::Frame,o.ChildContainer::ScrollingFrame
local r=p.PreviewContainer::TextButton local s:TextLabel,t=r.PreviewLabel,r.DropdownButton::TextLabel local u:ImageLabel
=t.Dropdown if o.state.isOpened.value then i=true l=o j=g._cycleTick o.lastOpenedTick=g._cycleTick+1 u.Image=h.ICONS.
RIGHT_POINTING_TRIANGLE q.Visible=true m(o)else if i then i=false l=nil o.lastClosedTick=g._cycleTick+1 end u.Image=h.
ICONS.DOWN_POINTING_TRIANGLE q.Visible=false end local v=o.state.index.value s.Text=if typeof(v)=='EnumItem'then v.Name
else tostring(v)end,ChildAdded=function(o:f.Combo,p:f.Widget)m(o)return o.ChildContainer end,Discard=function(o:f.Combo)
if l and l==o then l=nil i=false end o.Instance:Destroy()o.ChildContainer:Destroy()h.discardState(o)end}::f.WidgetClass)
end end)()end,function()local b,c,d=a(13)local e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f
.Internal,h:f.WidgetUtility)g.WidgetConstructor('Separator',{hasState=false,hasChildren=false,Args={},Events={},Generate
=function(i:f.Separator)local j=Instance.new'Frame'j.Name='Iris_Separator'if i.parentWidget.type=='SameLine'then j.Size=
UDim2.new(0,1,g._config.ItemWidth.Scale,g._config.ItemWidth.Offset)else j.Size=UDim2.new(g._config.ItemWidth.Scale,g.
_config.ItemWidth.Offset,0,1)end j.BackgroundColor3=g._config.SeparatorColor j.BackgroundTransparency=g._config.
SeparatorTransparency j.BorderSizePixel=0 h.UIListLayout(j,Enum.FillDirection.Vertical,UDim.new(0,0))return j end,Update
=function(i:f.Separator)end,Discard=function(i:f.Separator)i.Instance:Destroy()end}::f.WidgetClass)g.WidgetConstructor(
'Indent',{hasState=false,hasChildren=true,Args={Width=1},Events={},Generate=function(i:f.Indent)local j=Instance.new
'Frame'j.Name='Iris_Indent'j.AutomaticSize=Enum.AutomaticSize.Y j.Size=UDim2.new(g._config.ItemWidth,UDim.new())j.
BackgroundTransparency=1 j.BorderSizePixel=0 h.UIListLayout(j,Enum.FillDirection.Vertical,UDim.new(0,g._config.
ItemSpacing.Y))h.UIPadding(j,Vector2.zero)return j end,Update=function(i:f.Indent)local j=i.Instance::Frame j.UIPadding.
PaddingLeft=UDim.new(0,if i.arguments.Width then i.arguments.Width else g._config.IndentSpacing)end,ChildAdded=function(
i:f.Indent,j:f.Widget)return i.Instance end,Discard=function(i:f.Indent)i.Instance:Destroy()end}::f.WidgetClass)g.
WidgetConstructor('SameLine',{hasState=false,hasChildren=true,Args={Width=1,VerticalAlignment=2,HorizontalAlignment=3},
Events={},Generate=function(i:f.SameLine)local j=Instance.new'Frame'j.Name='Iris_SameLine'j.AutomaticSize=Enum.
AutomaticSize.Y j.Size=UDim2.new(g._config.ItemWidth,UDim.new())j.BackgroundTransparency=1 j.BorderSizePixel=0 h.
UIListLayout(j,Enum.FillDirection.Horizontal,UDim.new(0,0))return j end,Update=function(i:f.SameLine)local j=i.Instance
::Frame local k:UIListLayout=j.UIListLayout k.Padding=UDim.new(0,if i.arguments.Width then i.arguments.Width else g.
_config.ItemSpacing.X)if i.arguments.VerticalAlignment then k.VerticalAlignment=i.arguments.VerticalAlignment else k.
VerticalAlignment=Enum.VerticalAlignment.Top end if i.arguments.HorizontalAlignment then k.HorizontalAlignment=i.
arguments.HorizontalAlignment else k.HorizontalAlignment=Enum.HorizontalAlignment.Left end end,ChildAdded=function(i:f.
SameLine,j:f.Widget)return i.Instance end,Discard=function(i:f.SameLine)i.Instance:Destroy()end}::f.WidgetClass)g.
WidgetConstructor('Group',{hasState=false,hasChildren=true,Args={},Events={},Generate=function(i:f.Group)local j=
Instance.new'Frame'j.Name='Iris_Group'j.AutomaticSize=Enum.AutomaticSize.XY j.Size=UDim2.fromOffset(0,0)j.
BackgroundTransparency=1 j.BorderSizePixel=0 j.ClipsDescendants=false h.UIListLayout(j,Enum.FillDirection.Vertical,UDim.
new(0,g._config.ItemSpacing.Y))return j end,Update=function(i:f.Group)end,ChildAdded=function(i:f.Group,j:f.Widget)
return i.Instance end,Discard=function(i:f.Group)i.Instance:Destroy()end}::f.WidgetClass)end end)()end,function()local b
,c,d=a(14)local e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)
local i={hasState=false,hasChildren=false,Args={Image=1,Size=2,Rect=3,ScaleType=4,ResampleMode=5,TileSize=6,SliceCenter=
7,SliceScale=8},Discard=function(i:f.Image)i.Instance:Destroy()end}::f.WidgetClass g.WidgetConstructor('Image',h.extend(
i,{Events={hovered=h.EVENTS.hover(function(j:f.Widget)return j.Instance end)},Generate=function(j:f.Image)local k=
Instance.new'ImageLabel'k.Name='Iris_Image'k.BackgroundTransparency=1 k.BorderSizePixel=0 k.ImageColor3=g._config.
ImageColor k.ImageTransparency=g._config.ImageTransparency h.applyFrameStyle(k,true)return k end,Update=function(j:f.
Image)local k=j.Instance::ImageLabel k.Image=j.arguments.Image or h.ICONS.UNKNOWN_TEXTURE k.Size=j.arguments.Size if j.
arguments.ScaleType then k.ScaleType=j.arguments.ScaleType if j.arguments.ScaleType==Enum.ScaleType.Tile and j.arguments
.TileSize then k.TileSize=j.arguments.TileSize elseif j.arguments.ScaleType==Enum.ScaleType.Slice then if j.arguments.
SliceCenter then k.SliceCenter=j.arguments.SliceCenter end if j.arguments.SliceScale then k.SliceScale=j.arguments.
SliceScale end end end if j.arguments.Rect then k.ImageRectOffset=j.arguments.Rect.Min k.ImageRectSize=Vector2.new(j.
arguments.Rect.Width,j.arguments.Rect.Height)end if j.arguments.ResampleMode then k.ResampleMode=j.arguments.
ResampleMode end end}::f.WidgetClass))g.WidgetConstructor('ImageButton',h.extend(i,{Events={clicked=h.EVENTS.click(
function(j:f.Widget)return j.Instance end),rightClicked=h.EVENTS.rightClick(function(j:f.Widget)return j.Instance end),
doubleClicked=h.EVENTS.doubleClick(function(j:f.Widget)return j.Instance end),ctrlClicked=h.EVENTS.ctrlClick(function(j:
f.Widget)return j.Instance end),hovered=h.EVENTS.hover(function(j:f.Widget)return j.Instance end)},Generate=function(j:f
.ImageButton)local k=Instance.new'ImageButton'k.Name='Iris_ImageButton'k.AutomaticSize=Enum.AutomaticSize.XY k.
BackgroundColor3=g._config.FrameBgColor k.BackgroundTransparency=g._config.FrameBgTransparency k.BorderSizePixel=0 k.
Image=''k.ImageTransparency=1 k.AutoButtonColor=false h.applyFrameStyle(k,true)h.UIPadding(k,Vector2.new(g._config.
ImageBorderSize,g._config.ImageBorderSize))local l=Instance.new'ImageLabel'l.Name='ImageLabel'l.BackgroundTransparency=1
l.BorderSizePixel=0 l.ImageColor3=g._config.ImageColor l.ImageTransparency=g._config.ImageTransparency l.Parent=k h.
applyInteractionHighlights('Background',k,k,{Color=g._config.FrameBgColor,Transparency=g._config.FrameBgTransparency,
HoveredColor=g._config.FrameBgHoveredColor,HoveredTransparency=g._config.FrameBgHoveredTransparency,ActiveColor=g.
_config.FrameBgActiveColor,ActiveTransparency=g._config.FrameBgActiveTransparency})return k end,Update=function(j:f.
ImageButton)local k=j.Instance::TextButton local l:ImageLabel=k.ImageLabel l.Image=j.arguments.Image or h.ICONS.
UNKNOWN_TEXTURE l.Size=j.arguments.Size if j.arguments.ScaleType then l.ScaleType=j.arguments.ScaleType if j.arguments.
ScaleType==Enum.ScaleType.Tile and j.arguments.TileSize then l.TileSize=j.arguments.TileSize elseif j.arguments.
ScaleType==Enum.ScaleType.Slice then if j.arguments.SliceCenter then l.SliceCenter=j.arguments.SliceCenter end if j.
arguments.SliceScale then l.SliceScale=j.arguments.SliceScale end end end if j.arguments.Rect then l.ImageRectOffset=j.
arguments.Rect.Min l.ImageRectSize=Vector2.new(j.arguments.Rect.Width,j.arguments.Rect.Height)end if j.arguments.
ResampleMode then l.ResampleMode=j.arguments.ResampleMode end end}::f.WidgetClass))end end)()end,function()local b,c,d=
a(15)local e return(function(...)local f=d(c.Parent.Parent.Types)type InputDataTypes='Num'|'Vector2'|'Vector3'|'UDim'|
'UDim2'|'Color3'|'Color4'|'Rect'|'Enum'|''|string type InputType='Input'|'Drag'|'Slider'return function(g:f.Internal,h:f
.WidgetUtility)local i={Init=function(i:f.Widget)end,Get=function(i:f.Input<any>)return i.lastNumberChangedTick==g.
_cycleTick end}local function j<T>(k:T,l:number,m:f.Arguments)local n=k::unknown if typeof(n)=='number'then return n
elseif typeof(n)=='Vector2'then if l==1 then return n.X elseif l==2 then return n.Y end elseif typeof(n)=='Vector3'then
if l==1 then return n.X elseif l==2 then return n.Y elseif l==3 then return n.Z end elseif typeof(n)=='UDim'then if l==1
then return n.Scale elseif l==2 then return n.Offset end elseif typeof(n)=='UDim2'then if l==1 then return n.X.Scale
elseif l==2 then return n.X.Offset elseif l==3 then return n.Y.Scale elseif l==4 then return n.Y.Offset end elseif
typeof(n)=='Color3'then local o=if m.UseHSV then{n:ToHSV()}else{n.R,n.G,n.B}if l==1 then return o[1]elseif l==2 then
return o[2]elseif l==3 then return o[3]end elseif typeof(n)=='Rect'then if l==1 then return n.Min.X elseif l==2 then
return n.Min.Y elseif l==3 then return n.Max.X elseif l==4 then return n.Max.Y end elseif typeof(n)=='table'then return
n[l]end error(`Incorrect datatype or value: {k} {typeof(k)} {l}.`)end local function k<T>(l:T,m:number,n:number,o:f.
Arguments):T local p=l::unknown if typeof(p)=='number'then return n::any elseif typeof(p)=='Vector2'then if m==1 then
return Vector2.new(n,p.Y)::any elseif m==2 then return Vector2.new(p.X,n)::any end elseif typeof(p)=='Vector3'then if m
==1 then return Vector3.new(n,p.Y,p.Z)::any elseif m==2 then return Vector3.new(p.X,n,p.Z)::any elseif m==3 then return
Vector3.new(p.X,p.Y,n)::any end elseif typeof(p)=='UDim'then if m==1 then return UDim.new(n,p.Offset)::any elseif m==2
then return UDim.new(p.Scale,n)::any end elseif typeof(p)=='UDim2'then if m==1 then return UDim2.new(UDim.new(n,p.X.
Offset),p.Y)::any elseif m==2 then return UDim2.new(UDim.new(p.X.Scale,n),p.Y)::any elseif m==3 then return UDim2.new(p.
X,UDim.new(n,p.Y.Offset))::any elseif m==4 then return UDim2.new(p.X,UDim.new(p.Y.Scale,n))::any end elseif typeof(p)==
'Rect'then if m==1 then return Rect.new(Vector2.new(n,p.Min.Y),p.Max)::any elseif m==2 then return Rect.new(Vector2.new(
p.Min.X,n),p.Max)::any elseif m==3 then return Rect.new(p.Min,Vector2.new(n,p.Max.Y))::any elseif m==4 then return Rect.
new(p.Min,Vector2.new(p.Max.X,n))::any end elseif typeof(p)=='Color3'then if o.UseHSV then local q:number,r:number,s:
number=p:ToHSV()if m==1 then return Color3.fromHSV(n,r,s)::any elseif m==2 then return Color3.fromHSV(q,n,s)::any elseif
m==3 then return Color3.fromHSV(q,r,n)::any end end if m==1 then return Color3.new(n,p.G,p.B)::any elseif m==2 then
return Color3.new(p.R,n,p.B)::any elseif m==3 then return Color3.new(p.R,p.G,n)::any end end error(`Incorrect datatype or value {
l} {typeof(l)} {m}.`)end local l:{[InputDataTypes]:{number}},m:{[InputDataTypes]:{number}},n:{[InputDataTypes]:{number}}
,o:{[InputDataTypes]:{string}},p:{[InputDataTypes]:{number}}={Num={1},Vector2={1,1},Vector3={1,1,1},UDim={0.01,1},UDim2=
{0.01,1,0.01,1},Color3={1,1,1},Color4={1,1,1,1},Rect={1,1,1,1}},{Num={0},Vector2={0,0},Vector3={0,0,0},UDim={0,0},UDim2=
{0,0,0,0},Rect={0,0,0,0}},{Num={100},Vector2={100,100},Vector3={100,100,100},UDim={1,960},UDim2={1,960,1,960},Rect={960,
960,960,960}},{Num={''},Vector2={'X: ','Y: '},Vector3={'X: ','Y: ','Z: '},UDim={'',''},UDim2={'','','',''},Color3_RGB={
'R: ','G: ','B: '},Color3_HSV={'H: ','S: ','V: '},Color4_RGB={'R: ','G: ','B: ','T: '},Color4_HSV={'H: ','S: ','V: ',
'T: '},Rect={'X: ','Y: ','X: ','Y: '}},{Num={0},Vector2={0,0},Vector3={0,0,0},UDim={3,0},UDim2={3,0,3,0},Color3={0,0,0},
Color4={0,0,0,0},Rect={0,0,0,0}}local function q<T>(r:InputType,s:InputDataTypes,t:number,u:T):f.WidgetClass return{
hasState=true,hasChildren=false,Args={Text=1,Increment=2,Min=3,Max=4,Format=5},Events={numberChanged=i,hovered=h.EVENTS.
hover(function(v:f.Widget)return v.Instance end)},GenerateState=function(v:f.Input<T>)if v.state.number==nil then v.
state.number=g._widgetState(v,'number',u)end if v.state.editingText==nil then v.state.editingText=g._widgetState(v,
'editingText',0)end end,Update=function(v:f.Input<T>)local w=v.Instance::GuiObject local x:TextLabel=w.TextLabel x.Text=
v.arguments.Text or`Input {s}`if v.arguments.Format and typeof(v.arguments.Format)~='table'then v.arguments.Format={v.
arguments.Format}elseif not v.arguments.Format then local y={}for z=1,t do local A=p[s][z]if v.arguments.Increment then
local B=j(v.arguments.Increment,z,v.arguments::any)A=math.max(A,math.ceil(-math.log10(B==0 and 1 or B)),A)end if v.
arguments.Max then local B=j(v.arguments.Max,z,v.arguments::any)A=math.max(A,math.ceil(-math.log10(B==0 and 1 or B)),A)
end if v.arguments.Min then local B=j(v.arguments.Min,z,v.arguments::any)A=math.max(A,math.ceil(-math.log10(B==0 and 1
or B)),A)end if A>0 then y[z]=`%.{A}f`else y[z]='%d'end end v.arguments.Format=y v.arguments.Prefix=o[s]end if r==
'Input'and s=='Num'then w.SubButton.Visible=not v.arguments.NoButtons w.AddButton.Visible=not v.arguments.NoButtons
local y:TextBox,z=w.InputField1,if v.arguments.NoButtons then 0 else(2*g._config.ItemInnerSpacing.X)+(2*(g._config.
TextSize+2*g._config.FramePadding.Y))y.Size=UDim2.new(UDim.new(g._config.ContentWidth.Scale,g._config.ContentWidth.
Offset-z),g._config.ContentHeight)end if r=='Slider'then for y=1,t do local z=w:FindFirstChild('SliderField'..tostring(y
))::TextButton local A:Frame,B,C,D=z.GrabBar,v.arguments.Increment and j(v.arguments.Increment,y,v.arguments::any)or l[s
][y],v.arguments.Min and j(v.arguments.Min,y,v.arguments::any)or m[s][y],v.arguments.Max and j(v.arguments.Max,y,v.
arguments::any)or n[s][y]local E=1/math.floor((1+D-C)/B)A.Size=UDim2.fromScale(E,1)end local y,z=#g._postCycleCallbacks+
1,g._cycleTick+1 g._postCycleCallbacks[y]=function()if g._cycleTick>=z then if v.lastCycleTick~=-1 then v.state.number.
lastChangeTick=g._cycleTick g._widgets[`Slider{s}`].UpdateState(v)end g._postCycleCallbacks[y]=nil end end end end,
Discard=function(v:f.Input<T>)v.Instance:Destroy()h.discardState(v)end}::f.WidgetClass end local function r<T>(s:f.Input
<T>,t:TextBox,u:number,v:InputDataTypes)local w,x,y=tonumber(t.Text:match'-?%d*%.?%d*'),s.state.number,s if v=='Color4'
and u==4 then x=y.state.transparency elseif v=='Color3'or v=='Color4'then x=y.state.color end if w~=nil then if v==
'Color3'or v=='Color4'and not y.arguments.UseFloats then w=w/255 end if s.arguments.Min~=nil then w=math.max(w,j(s.
arguments.Min,u,s.arguments::any))end if s.arguments.Max~=nil then w=math.min(w,j(s.arguments.Max,u,s.arguments::any))
end if s.arguments.Increment then w=math.round(w/j(s.arguments.Increment,u,s.arguments::any))*j(s.arguments.Increment,u,
s.arguments::any)end x:set(k(x.value,u,w,s.arguments::any))s.lastNumberChangedTick=g._cycleTick+1 end local z=j(x.value,
u,s.arguments::any)if v=='Color3'or v=='Color4'and not y.arguments.UseFloats then z=math.round(z*255)end local A=s.
arguments.Format[u]or s.arguments.Format[1]if s.arguments.Prefix then A=s.arguments.Prefix[u]..A end t.Text=string.
format(A,z)s.state.editingText:set(0)t:ReleaseFocus(true)end local s:<T>(dataType:InputDataTypes,components:number,
defaultValue:T)->f.WidgetClass do local function t(u:f.Input<number>,v:GuiObject,w:number)local x=h.abstractButton.
Generate(u)::TextButton x.Name='SubButton'x.Size=UDim2.fromOffset(g._config.TextSize+2*g._config.FramePadding.Y,g.
_config.TextSize)x.Text='-'x.TextXAlignment=Enum.TextXAlignment.Center x.ZIndex=5 x.LayoutOrder=5 x.Parent=v h.
applyButtonClick(x,function()local y=h.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)or h.UserInputService:
IsKeyDown(Enum.KeyCode.RightControl)local z=(u.arguments.Increment and j(u.arguments.Increment,1,u.arguments::f.Argument
)or 1)*(y and 100 or 1)local A=u.state.number.value-z if u.arguments.Min~=nil then A=math.max(A,j(u.arguments.Min,1,u.
arguments::f.Argument))end if u.arguments.Max~=nil then A=math.min(A,j(u.arguments.Max,1,u.arguments::f.Argument))end u.
state.number:set(A)u.lastNumberChangedTick=g._cycleTick+1 end)local y=h.abstractButton.Generate(u)::TextButton y.Name=
'AddButton'y.Size=UDim2.fromOffset(g._config.TextSize+2*g._config.FramePadding.Y,g._config.TextSize)y.Text='+'y.
TextXAlignment=Enum.TextXAlignment.Center y.ZIndex=6 y.LayoutOrder=6 y.Parent=v h.applyButtonClick(y,function()local z=h
.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)or h.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)local A=(
u.arguments.Increment and j(u.arguments.Increment,1,u.arguments::f.Argument)or 1)*(z and 100 or 1)local B=u.state.number
.value+A if u.arguments.Min~=nil then B=math.max(B,j(u.arguments.Min,1,u.arguments::f.Argument))end if u.arguments.Max~=
nil then B=math.min(B,j(u.arguments.Max,1,u.arguments::f.Argument))end u.state.number:set(B)u.lastNumberChangedTick=g.
_cycleTick+1 end)return 2*g._config.ItemInnerSpacing.X+2*w end local function u<T>(v:f.Input<T>,w:number,x:UDim,y:
InputDataTypes)local z=Instance.new'TextBox'z.Name='InputField'..tostring(w)z.AutomaticSize=Enum.AutomaticSize.Y z.Size=
UDim2.new(x,g._config.ContentHeight)z.BackgroundColor3=g._config.FrameBgColor z.BackgroundTransparency=g._config.
FrameBgTransparency z.TextTruncate=Enum.TextTruncate.AtEnd z.ClearTextOnFocus=false z.ZIndex=w z.LayoutOrder=w z.
ClipsDescendants=true h.applyFrameStyle(z)h.applyTextStyle(z)h.UISizeConstraint(z,Vector2.xAxis)z.FocusLost:Connect(
function()r(v,z,w,y)end)z.Focused:Connect(function()z.CursorPosition=#z.Text+1 z.SelectionStart=1 v.state.editingText:
set(w)end)return z end function s<T>(v:InputDataTypes,w:number,x:T)local y=q('Input',v,w,x)return h.extend(y,{Generate=
function(z:f.Input<T>)local A=Instance.new'Frame'A.Name='Iris_Input'..v A.AutomaticSize=Enum.AutomaticSize.Y A.Size=
UDim2.new(g._config.ItemWidth,UDim.new())A.BackgroundTransparency=1 A.BorderSizePixel=0 h.UIListLayout(A,Enum.
FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local
B,C=0,g._config.TextSize+2*g._config.FramePadding.Y if w==1 then B=t(z::any,A,C)end local D=UDim.new(g._config.
ContentWidth.Scale/w,(g._config.ContentWidth.Offset-(g._config.ItemInnerSpacing.X*(w-1))-B)/w)local E=UDim.new(D.Scale*(
w-1),(D.Offset*(w-1))+(g._config.ItemInnerSpacing.X*(w-1))+B)local F=g._config.ContentWidth-E for G=1,w do u(z,G,if G==w
then F else D,v).Parent=A end local G=Instance.new'TextLabel'G.Name='TextLabel'G.AutomaticSize=Enum.AutomaticSize.XY G.
BackgroundTransparency=1 G.BorderSizePixel=0 G.LayoutOrder=7 h.applyTextStyle(G)G.Parent=A return A end,UpdateState=
function(z:f.Input<T>)local A=z.Instance::GuiObject for B=1,w do local C:TextBox,D=A:FindFirstChild('InputField'..
tostring(B)),z.arguments.Format[B]or z.arguments.Format[1]if z.arguments.Prefix then D=z.arguments.Prefix[B]..D end C.
Text=string.format(D,j(z.state.number.value,B,z.arguments::any))end end})end end local t:<T>(dataType:InputDataTypes,
components:number,defaultValue:T)->f.WidgetClass,u:(dataType:InputDataTypes,...any)->f.WidgetClass do local v,w,x,y:
InputDataTypes|'',z:f.Input<f.InputDataType>?=0,false,0,''local function A()local B=h.getMouseLocation().X local C=B-v v
=B if w==false then return end if z==nil then return end local D=z.state.number if y=='Color3'or y=='Color4'then local E
=z D=E.state.color if x==4 then D=E.state.transparency end end local E=z.arguments.Increment and j(z.arguments.Increment
,x,z.arguments::any)or l[y][x]E*=(h.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)or h.UserInputService:IsKeyDown(
Enum.KeyCode.RightShift))and 10 or 1 E*=(h.UserInputService:IsKeyDown(Enum.KeyCode.LeftAlt)or h.UserInputService:
IsKeyDown(Enum.KeyCode.RightAlt))and 0.1 or 1 E*=(y=='Color3'or y=='Color4')and 5 or 1 local F=j(D.value,x,z.arguments::
any)local G=F+(C*E)if z.arguments.Min~=nil then G=math.max(G,j(z.arguments.Min,x,z.arguments::any))end if z.arguments.
Max~=nil then G=math.min(G,j(z.arguments.Max,x,z.arguments::any))end D:set(k(D.value,x,G,z.arguments::any))z.
lastNumberChangedTick=g._cycleTick+1 end local function B(C:f.Input<f.InputDataType>,D:InputDataTypes,E:number,F:number,
G:number)local H=h.getTime()local I,J=H-C.lastClickedTime<g._config.MouseDoubleClickTime,h.UserInputService:IsKeyDown(
Enum.KeyCode.LeftControl)or h.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)if(I and(Vector2.new(F,G)-C.
lastClickedPosition).Magnitude<g._config.MouseDoubleClickMaxDist)or J then C.state.editingText:set(E)else C.
lastClickedTime=H C.lastClickedPosition=Vector2.new(F,G)w=true z=C x=E y=D A()end end h.registerEvent('InputChanged',
function()if not g._started then return end A()end)h.registerEvent('InputEnded',function(C:InputObject)if not g._started
then return end if C.UserInputType==Enum.UserInputType.MouseButton1 and w then w=false z=nil x=0 end end)local function 
C<T>(D:f.Input<T>,E:number,F:UDim2,G:InputDataTypes)local H=Instance.new'TextButton'H.Name='DragField'..tostring(E)H.
AutomaticSize=Enum.AutomaticSize.Y H.Size=F H.BackgroundColor3=g._config.FrameBgColor H.BackgroundTransparency=g._config
.FrameBgTransparency H.Text=''H.AutoButtonColor=false H.LayoutOrder=E H.ClipsDescendants=true h.applyFrameStyle(H)h.
applyTextStyle(H)h.UISizeConstraint(H,Vector2.xAxis)H.TextXAlignment=Enum.TextXAlignment.Center h.
applyInteractionHighlights('Background',H,H,{Color=g._config.FrameBgColor,Transparency=g._config.FrameBgTransparency,
HoveredColor=g._config.FrameBgHoveredColor,HoveredTransparency=g._config.FrameBgHoveredTransparency,ActiveColor=g.
_config.FrameBgActiveColor,ActiveTransparency=g._config.FrameBgActiveTransparency})local I=Instance.new'TextBox'I.Name=
'InputField'I.Size=UDim2.fromScale(1,1)I.BackgroundTransparency=1 I.ClearTextOnFocus=false I.TextTruncate=Enum.
TextTruncate.AtEnd I.ClipsDescendants=true I.Visible=false h.applyFrameStyle(I,true)h.applyTextStyle(I)I.Parent=H I.
FocusLost:Connect(function()r(D,I,E,G)end)I.Focused:Connect(function()I.CursorPosition=#I.Text+1 I.SelectionStart=1 D.
state.editingText:set(E)end)h.applyButtonDown(H,function(J:number,K:number)B(D::any,G,E,J,K)end)return H end function t<
T>(D:InputDataTypes,E:number,F:T)local G=q('Drag',D,E,F)return h.extend(G,{Generate=function(H:f.Input<T>)H.
lastClickedTime=-1 H.lastClickedPosition=Vector2.zero local I=Instance.new'Frame'I.Name='Iris_Drag'..D I.AutomaticSize=
Enum.AutomaticSize.Y I.Size=UDim2.new(g._config.ItemWidth,UDim.new())I.BackgroundTransparency=1 I.BorderSizePixel=0 h.
UIListLayout(I,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.
VerticalAlignment.Center local J,K=0,g._config.TextSize+2*g._config.FramePadding.Y if D=='Color3'or D=='Color4'then J+=g
._config.ItemInnerSpacing.X+K local L=Instance.new'ImageLabel'L.Name='ColorBox'L.Size=UDim2.fromOffset(K,K)L.
BorderSizePixel=0 L.Image=h.ICONS.ALPHA_BACKGROUND_TEXTURE L.ImageTransparency=1 L.LayoutOrder=5 h.applyFrameStyle(L,
true)L.Parent=I end local L=UDim.new(g._config.ContentWidth.Scale/E,(g._config.ContentWidth.Offset-(g._config.
ItemInnerSpacing.X*(E-1))-J)/E)local M=UDim.new(L.Scale*(E-1),(L.Offset*(E-1))+(g._config.ItemInnerSpacing.X*(E-1))+J)
local N=g._config.ContentWidth-M for O=1,E do C(H,O,if O==E then UDim2.new(N,g._config.ContentHeight)else UDim2.new(L,g.
_config.ContentHeight),D).Parent=I end local O=Instance.new'TextLabel'O.Name='TextLabel'O.AutomaticSize=Enum.
AutomaticSize.XY O.BackgroundTransparency=1 O.BorderSizePixel=0 O.LayoutOrder=6 h.applyTextStyle(O)O.Parent=I return I
end,UpdateState=function(H:f.Input<T>)local I,J=H.Instance::Frame,H::any for K=1,E do local L=H.state.number if D==
'Color3'or D=='Color4'then L=J.state.color if K==4 then L=J.state.transparency end end local M=I:FindFirstChild(
'DragField'..tostring(K))::TextButton local N:TextBox,O=M.InputField,j(L.value,K,H.arguments::any)if(D=='Color3'or D==
'Color4')and not J.arguments.UseFloats then O=math.round(O*255)end local Q=H.arguments.Format[K]or H.arguments.Format[1]
if H.arguments.Prefix then Q=H.arguments.Prefix[K]..Q end M.Text=string.format(Q,O)N.Text=tostring(O)if H.state.
editingText.value==K then N.Visible=true N:CaptureFocus()M.TextTransparency=1 else N.Visible=false M.TextTransparency=g.
_config.TextTransparency end end if D=='Color3'or D=='Color4'then local K:ImageLabel=I.ColorBox K.BackgroundColor3=J.
state.color.value if D=='Color4'then K.ImageTransparency=1-J.state.transparency.value end end end})end function u(D:
InputDataTypes,...:any)local E={...}local F=t(D,D=='Color4'and 4 or 3,E[1])return h.extend(F,{Args={Text=1,UseFloats=2,
UseHSV=3,Format=4},Update=function(G:f.InputColor4)local H=G.Instance::GuiObject local I:TextLabel=H.TextLabel I.Text=G.
arguments.Text or`Drag {D}`if G.arguments.Format and typeof(G.arguments.Format)~='table'then G.arguments.Format={G.
arguments.Format}elseif not G.arguments.Format then if G.arguments.UseFloats then G.arguments.Format={'%.3f'}else G.
arguments.Format={'%d'}end G.arguments.Prefix=o[D..if G.arguments.UseHSV then'_HSV'else'_RGB']end G.arguments.Min={0,0,0
,0}G.arguments.Max={1,1,1,1}G.arguments.Increment={0.001,0.001,0.001,0.001}if G.state then G.state.color.lastChangeTick=
g._cycleTick if D=='Color4'then G.state.transparency.lastChangeTick=g._cycleTick end g._widgets[G.type].UpdateState(G)
end end,GenerateState=function(G:f.InputColor4)if G.state.color==nil then G.state.color=g._widgetState(G,'color',E[1])
end if D=='Color4'then if G.state.transparency==nil then G.state.transparency=g._widgetState(G,'transparency',E[2])end
end if G.state.editingText==nil then G.state.editingText=g._widgetState(G,'editingText',false)end end})end end local v:<
T>(dataType:InputDataTypes,components:number,defaultValue:T)->f.WidgetClass,w:(enum:Enum,item:EnumItem)->f.WidgetClass
do local x,y,z:InputDataTypes|'',A:f.Input<f.InputDataType>?=false,0,''local function B()if x==false then return end if
A==nil then return end local C=A.Instance::Frame local D=C:FindFirstChild('SliderField'..tostring(y))::TextButton local
E:Frame,F,G,H=D.GrabBar,A.arguments.Increment and j(A.arguments.Increment,y,A.arguments::any)or l[z][y],A.arguments.Min
and j(A.arguments.Min,y,A.arguments::any)or m[z][y],A.arguments.Max and j(A.arguments.Max,y,A.arguments::any)or n[z][y]
local I=E.AbsoluteSize.X local J=h.getMouseLocation().X-(D.AbsolutePosition.X-h.GuiOffset.X+I/2)local K,L=J/(D.
AbsoluteSize.X-I),math.floor((H-G)/F)local M=math.clamp(math.round(K*L)*F+G,G,H)A.state.number:set(k(A.state.number.
value,y,M,A.arguments::any))A.lastNumberChangedTick=g._cycleTick+1 end local function C(D:f.Input<f.InputDataType>,E:
InputDataTypes,F:number)local G=h.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)or h.UserInputService:IsKeyDown(
Enum.KeyCode.RightControl)if G then D.state.editingText:set(F)else x=true A=D y=F z=E B()end end h.registerEvent(
'InputChanged',function()if not g._started then return end B()end)h.registerEvent('InputEnded',function(D:InputObject)if
not g._started then return end if D.UserInputType==Enum.UserInputType.MouseButton1 and x then x=false A=nil y=0 z=''end
end)local function D<T>(E:f.Input<T>,F:number,G:UDim2,H:InputDataTypes)local I=Instance.new'TextButton'I.Name=
'SliderField'..tostring(F)I.AutomaticSize=Enum.AutomaticSize.Y I.Size=G I.BackgroundColor3=g._config.FrameBgColor I.
BackgroundTransparency=g._config.FrameBgTransparency I.Text=''I.AutoButtonColor=false I.LayoutOrder=F I.ClipsDescendants
=true h.applyFrameStyle(I)h.applyTextStyle(I)h.UISizeConstraint(I,Vector2.xAxis)local J=Instance.new'TextLabel'J.Name=
'OverlayText'J.Size=UDim2.fromScale(1,1)J.BackgroundTransparency=1 J.BorderSizePixel=0 J.ZIndex=10 J.ClipsDescendants=
true h.applyTextStyle(J)J.TextXAlignment=Enum.TextXAlignment.Center J.Parent=I h.applyInteractionHighlights('Background'
,I,I,{Color=g._config.FrameBgColor,Transparency=g._config.FrameBgTransparency,HoveredColor=g._config.FrameBgHoveredColor
,HoveredTransparency=g._config.FrameBgHoveredTransparency,ActiveColor=g._config.FrameBgActiveColor,ActiveTransparency=g.
_config.FrameBgActiveTransparency})local K=Instance.new'TextBox'K.Name='InputField'K.Size=UDim2.fromScale(1,1)K.
BackgroundTransparency=1 K.ClearTextOnFocus=false K.TextTruncate=Enum.TextTruncate.AtEnd K.ClipsDescendants=true K.
Visible=false h.applyFrameStyle(K,true)h.applyTextStyle(K)K.Parent=I K.FocusLost:Connect(function()r(E,K,F,H)end)K.
Focused:Connect(function()K.CursorPosition=#K.Text+1 K.SelectionStart=1 E.state.editingText:set(F)end)h.applyButtonDown(
I,function()C(E::any,H,F)end)local L=Instance.new'Frame'L.Name='GrabBar'L.AnchorPoint=Vector2.new(0.5,0.5)L.Position=
UDim2.fromScale(0,0.5)L.BackgroundColor3=g._config.SliderGrabColor L.Transparency=g._config.SliderGrabTransparency L.
BorderSizePixel=0 L.ZIndex=5 h.applyInteractionHighlights('Background',I,L,{Color=g._config.SliderGrabColor,Transparency
=g._config.SliderGrabTransparency,HoveredColor=g._config.SliderGrabColor,HoveredTransparency=g._config.
SliderGrabTransparency,ActiveColor=g._config.SliderGrabActiveColor,ActiveTransparency=g._config.
SliderGrabActiveTransparency})if g._config.GrabRounding>0 then h.UICorner(L,g._config.GrabRounding)end h.
UISizeConstraint(L,Vector2.new(g._config.GrabMinSize,0))L.Parent=I return I end function v<T>(E:InputDataTypes,F:number,
G:T)local H=q('Slider',E,F,G)return h.extend(H,{Generate=function(I:f.Input<T>)local J=Instance.new'Frame'J.Name=
'Iris_Slider'..E J.AutomaticSize=Enum.AutomaticSize.Y J.Size=UDim2.new(g._config.ItemWidth,UDim.new())J.
BackgroundTransparency=1 J.BorderSizePixel=0 h.UIListLayout(J,Enum.FillDirection.Horizontal,UDim.new(0,g._config.
ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local K=UDim.new(g._config.ContentWidth.Scale/F,(g.
_config.ContentWidth.Offset-(g._config.ItemInnerSpacing.X*(F-1)))/F)local L=UDim.new(K.Scale*(F-1),(K.Offset*(F-1))+(g.
_config.ItemInnerSpacing.X*(F-1)))local M=g._config.ContentWidth-L for N=1,F do D(I,N,if N==F then UDim2.new(M,g._config
.ContentHeight)else UDim2.new(K,g._config.ContentHeight),E).Parent=J end local N=Instance.new'TextLabel'N.Name=
'TextLabel'N.AutomaticSize=Enum.AutomaticSize.XY N.BackgroundTransparency=1 N.BorderSizePixel=0 N.LayoutOrder=5 h.
applyTextStyle(N)N.Parent=J return J end,UpdateState=function(I:f.Input<T>)local J=I.Instance::Frame for K=1,F do local
L=J:FindFirstChild('SliderField'..tostring(K))::TextButton local M:TextBox,N:TextLabel,O:Frame,Q,R=L.InputField,L.
OverlayText,L.GrabBar,j(I.state.number.value,K,I.arguments::any),I.arguments.Format[K]or I.arguments.Format[1]if I.
arguments.Prefix then R=I.arguments.Prefix[K]..R end N.Text=string.format(R,Q)M.Text=tostring(Q)local S,T,U,V=I.
arguments.Increment and j(I.arguments.Increment,K,I.arguments::any)or l[E][K],I.arguments.Min and j(I.arguments.Min,K,I.
arguments::any)or m[E][K],I.arguments.Max and j(I.arguments.Max,K,I.arguments::any)or n[E][K],L.AbsoluteSize.X local W,X
,Y=V-O.AbsoluteSize.X,(Q-T)/(U-T),math.floor((U-T)/S)local Z=math.clamp(math.floor((X*Y))/Y,0,1)local _=((W/V)*Z)+((1-(W
/V))/2)O.Position=UDim2.fromScale(_,0.5)if I.state.editingText.value==K then M.Visible=true N.Visible=false O.Visible=
false M:CaptureFocus()else M.Visible=false N.Visible=true O.Visible=true end end end})end function w(E:Enum,F:EnumItem)
local G:f.WidgetClass,H=v('Enum',1,F.Value),{string}for I,J in E:GetEnumItems()do H[J.Value]=J.Name end return h.extend(
G,{Args={Text=1},Update=function(I:f.InputEnum)local J=I.Instance::GuiObject local K:TextLabel=J.TextLabel K.Text=I.
arguments.Text or'Input Enum'I.arguments.Increment=1 I.arguments.Min=0 I.arguments.Max=#E:GetEnumItems()-1 local L=J:
FindFirstChild'SliderField1'::TextButton local M:Frame,N=L.GrabBar,1/math.floor(#E:GetEnumItems())M.Size=UDim2.
fromScale(N,1)end,GenerateState=function(I:f.InputEnum)if I.state.number==nil then I.state.number=g._widgetState(I,
'number',F.Value)end if I.state.enumItem==nil then I.state.enumItem=g._widgetState(I,'enumItem',F)end if I.state.
editingText==nil then I.state.editingText=g._widgetState(I,'editingText',false)end end})end end do local x:f.WidgetClass
=s('Num',1,0)x.Args.NoButtons=6 g.WidgetConstructor('InputNum',x)end g.WidgetConstructor('InputVector2',s('Vector2',2,
Vector2.zero))g.WidgetConstructor('InputVector3',s('Vector3',3,Vector3.zero))g.WidgetConstructor('InputUDim',s('UDim',2,
UDim.new()))g.WidgetConstructor('InputUDim2',s('UDim2',4,UDim2.new()))g.WidgetConstructor('InputRect',s('Rect',4,Rect.
new(0,0,0,0)))g.WidgetConstructor('DragNum',t('Num',1,0))g.WidgetConstructor('DragVector2',t('Vector2',2,Vector2.zero))g
.WidgetConstructor('DragVector3',t('Vector3',3,Vector3.zero))g.WidgetConstructor('DragUDim',t('UDim',2,UDim.new()))g.
WidgetConstructor('DragUDim2',t('UDim2',4,UDim2.new()))g.WidgetConstructor('DragRect',t('Rect',4,Rect.new(0,0,0,0)))g.
WidgetConstructor('InputColor3',u('Color3',Color3.fromRGB(0,0,0)))g.WidgetConstructor('InputColor4',u('Color4',Color3.
fromRGB(0,0,0),0))g.WidgetConstructor('SliderNum',v('Num',1,0))g.WidgetConstructor('SliderVector2',v('Vector2',2,Vector2
.zero))g.WidgetConstructor('SliderVector3',v('Vector3',3,Vector3.zero))g.WidgetConstructor('SliderUDim',v('UDim',2,UDim.
new()))g.WidgetConstructor('SliderUDim2',v('UDim2',4,UDim2.new()))g.WidgetConstructor('SliderRect',v('Rect',4,Rect.new(0
,0,0,0)))g.WidgetConstructor('InputText',{hasState=true,hasChildren=false,Args={Text=1,TextHint=2,ReadOnly=3,MultiLine=4
},Events={textChanged={Init=function(x:f.InputText)x.lastTextChangedTick=0 end,Get=function(x:f.InputText)return x.
lastTextChangedTick==g._cycleTick end},hovered=h.EVENTS.hover(function(x:f.Widget)return x.Instance end)},Generate=
function(x:f.InputText)local y:Frame=Instance.new'Frame'y.Name='Iris_InputText'y.AutomaticSize=Enum.AutomaticSize.Y y.
Size=UDim2.new(g._config.ItemWidth,UDim.new())y.BackgroundTransparency=1 y.BorderSizePixel=0 h.UIListLayout(y,Enum.
FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local
z:TextBox=Instance.new'TextBox'z.Name='InputField'z.AutomaticSize=Enum.AutomaticSize.Y z.Size=UDim2.new(g._config.
ContentWidth,g._config.ContentHeight)z.BackgroundColor3=g._config.FrameBgColor z.BackgroundTransparency=g._config.
FrameBgTransparency z.Text=''z.TextYAlignment=Enum.TextYAlignment.Top z.PlaceholderColor3=g._config.TextDisabledColor z.
ClearTextOnFocus=false z.ClipsDescendants=true h.applyFrameStyle(z)h.applyTextStyle(z)h.UISizeConstraint(z,Vector2.xAxis
)z.Parent=y z.FocusLost:Connect(function()x.state.text:set(z.Text)x.lastTextChangedTick=g._cycleTick+1 end)local A:
number,B:TextLabel=g._config.TextSize+2*g._config.FramePadding.Y,Instance.new'TextLabel'B.Name='TextLabel'B.
AutomaticSize=Enum.AutomaticSize.X B.Size=UDim2.fromOffset(0,A)B.BackgroundTransparency=1 B.BorderSizePixel=0 B.
LayoutOrder=1 h.applyTextStyle(B)B.Parent=y return y end,GenerateState=function(x:f.InputText)if x.state.text==nil then
x.state.text=g._widgetState(x,'text','')end end,Update=function(x:f.InputText)local y=x.Instance::Frame local z:
TextLabel,A:TextBox=y.TextLabel,y.InputField z.Text=x.arguments.Text or'Input Text'A.PlaceholderText=x.arguments.
TextHint or''A.TextEditable=not x.arguments.ReadOnly A.MultiLine=x.arguments.MultiLine or false end,UpdateState=function
(x:f.InputText)local y=x.Instance::Frame local z:TextBox=y.InputField z.Text=x.state.text.value end,Discard=function(x:f
.InputText)x.Instance:Destroy()h.discardState(x)end}::f.WidgetClass)end end)()end,function()local b,c,d=a(16)local e
return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)local i,j:{f.Menu},k:
f.Menu?=false,{}local function l(m:number?)for n=#j,m and m+1 or 1,-1 do local o=j[n]o.state.isOpened:set(false)o.
Instance.BackgroundColor3=g._config.HeaderColor o.Instance.BackgroundTransparency=1 table.remove(j,n)end if#j==0 then i=
false k=nil end end local function m(n:f.Menu)local o,p,q=n.parentWidget.type=='Menu',n.Instance::Frame,n.ChildContainer
::ScrollingFrame q.Size=UDim2.fromOffset(p.AbsoluteSize.X,0)if q.Parent==nil then return end local r,s,t,u,v:Vector2=p.
AbsolutePosition-h.GuiOffset,p.AbsoluteSize,q.AbsoluteSize,g._config.PopupBorderSize,q.Parent.AbsoluteSize local w,x,y=r
.X,Vector2.zero if o then if r.X+t.X>v.X then x=Vector2.xAxis else w=r.X+s.X end end if r.Y+t.Y>v.Y then y=r.Y-u+(o and
s.Y or 0)x+=Vector2.yAxis else y=r.Y+u+(o and 0 or s.Y)end q.Position=UDim2.fromOffset(w,y)q.AnchorPoint=x end h.
registerEvent('InputBegan',function(n:InputObject)if not g._started then return end if n.UserInputType~=Enum.
UserInputType.MouseButton1 and n.UserInputType~=Enum.UserInputType.MouseButton2 then return end if i==false then return
end if k==nil then return end local o,p=false,h.getMouseLocation()for q,r in j do for s,t in{r.ChildContainer,r.Instance
}do local u=t.AbsolutePosition-h.GuiOffset local v=u+t.AbsoluteSize if h.isPosInsideRect(p,u,v)then o=true break end end
if o then break end end if not o then l()end end)g.WidgetConstructor('MenuBar',{hasState=false,hasChildren=true,Args={},
Events={},Generate=function(n:f.MenuBar)local o=Instance.new'Frame'o.Name='Iris_MenuBar'o.AutomaticSize=Enum.
AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.BackgroundColor3=g._config.MenubarBgColor o.BackgroundTransparency=g.
_config.MenubarBgTransparency o.BorderSizePixel=0 o.ClipsDescendants=true h.UIPadding(o,Vector2.new(g._config.
WindowPadding.X,1))h.UIListLayout(o,Enum.FillDirection.Horizontal,UDim.new()).VerticalAlignment=Enum.VerticalAlignment.
Center h.applyFrameStyle(o,true,true)return o end,Update=function(n:f.Widget)end,ChildAdded=function(n:f.MenuBar,o:f.
Widget)return n.Instance end,Discard=function(n:f.MenuBar)n.Instance:Destroy()end}::f.WidgetClass)g.WidgetConstructor(
'Menu',{hasState=true,hasChildren=true,Args={Text=1},Events={clicked=h.EVENTS.click(function(n:f.Widget)return n.
Instance end),hovered=h.EVENTS.hover(function(n:f.Widget)return n.Instance end),opened={Init=function(n:f.Menu)end,Get=
function(n:f.Menu)return n.lastOpenedTick==g._cycleTick end},closed={Init=function(n:f.Menu)end,Get=function(n:f.Menu)
return n.lastClosedTick==g._cycleTick end}},Generate=function(n:f.Menu)local o:TextButton n.ButtonColors={Color=g.
_config.HeaderColor,Transparency=1,HoveredColor=g._config.HeaderHoveredColor,HoveredTransparency=g._config.
HeaderHoveredTransparency,ActiveColor=g._config.HeaderHoveredColor,ActiveTransparency=g._config.
HeaderHoveredTransparency}if n.parentWidget.type=='Menu'then o=Instance.new'TextButton'o.Name='Menu'o.AutomaticSize=Enum
.AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.BackgroundColor3=g._config.HeaderColor o.BackgroundTransparency=1 o.
BorderSizePixel=0 o.Text=''o.AutoButtonColor=false local p=h.UIPadding(o,g._config.FramePadding)p.PaddingTop=p.
PaddingTop-UDim.new(0,1)h.UIListLayout(o,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).
VerticalAlignment=Enum.VerticalAlignment.Center local q=Instance.new'TextLabel'q.Name='TextLabel'q.AutomaticSize=Enum.
AutomaticSize.XY q.BackgroundTransparency=1 q.BorderSizePixel=0 h.applyTextStyle(q)q.Parent=o local r=g._config.TextSize
+2*g._config.FramePadding.Y local s=math.round(0.2*r)local t,u=r-2*s,Instance.new'ImageLabel'u.Name='Icon'u.Size=UDim2.
fromOffset(t,t)u.BackgroundTransparency=1 u.BorderSizePixel=0 u.ImageColor3=g._config.TextColor u.ImageTransparency=g.
_config.TextTransparency u.Image=h.ICONS.RIGHT_POINTING_TRIANGLE u.LayoutOrder=1 u.Parent=o else o=Instance.new
'TextButton'o.Name='Menu'o.AutomaticSize=Enum.AutomaticSize.XY o.Size=UDim2.fromScale(0,0)o.BackgroundColor3=g._config.
HeaderColor o.BackgroundTransparency=1 o.BorderSizePixel=0 o.Text=''o.AutoButtonColor=false o.ClipsDescendants=true h.
applyTextStyle(o)h.UIPadding(o,Vector2.new(g._config.ItemSpacing.X,g._config.FramePadding.Y))end h.
applyInteractionHighlights('Background',o,o,n.ButtonColors)h.applyButtonClick(o,function()local p=if#j<=1 then not n.
state.isOpened.value else true n.state.isOpened:set(p)i=p k=p and n or nil if#j<=1 then if p then table.insert(j,n)else
table.remove(j)end end end)h.applyMouseEnter(o,function()if i and k and k~=n then local p=n.parentWidget::f.Menu local q
=table.find(j,p)l(q)n.state.isOpened:set(true)k=n i=true table.insert(j,n)end end)local p=Instance.new'ScrollingFrame'p.
Name='MenuContainer'p.AutomaticSize=Enum.AutomaticSize.XY p.Size=UDim2.fromOffset(0,0)p.BackgroundColor3=g._config.
PopupBgColor p.BackgroundTransparency=g._config.PopupBgTransparency p.BorderSizePixel=0 p.AutomaticCanvasSize=Enum.
AutomaticSize.Y p.ScrollBarImageTransparency=g._config.ScrollbarGrabTransparency p.ScrollBarImageColor3=g._config.
ScrollbarGrabColor p.ScrollBarThickness=g._config.ScrollbarSize p.CanvasSize=UDim2.fromScale(0,0)p.
VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar p.TopImage=h.ICONS.BLANK_SQUARE p.MidImage=h.ICONS.BLANK_SQUARE p.
BottomImage=h.ICONS.BLANK_SQUARE p.ZIndex=6 p.LayoutOrder=6 p.ClipsDescendants=true h.UIStroke(p,g._config.
WindowBorderSize,g._config.BorderColor,g._config.BorderTransparency)h.UIPadding(p,Vector2.new(2,g._config.WindowPadding.
Y-g._config.ItemSpacing.Y))h.UIListLayout(p,Enum.FillDirection.Vertical,UDim.new(0,1)).VerticalAlignment=Enum.
VerticalAlignment.Top local q=g._rootInstance and g._rootInstance:FindFirstChild'PopupScreenGui'::GuiObject p.Parent=q n
.ChildContainer=p return o end,Update=function(n:f.Menu)local o,p:TextLabel=n.Instance::TextButton if n.parentWidget.
type=='Menu'then p=o.TextLabel else p=o end p.Text=n.arguments.Text or'Menu'end,ChildAdded=function(n:f.Menu,o:f.Widget)
m(n)return n.ChildContainer end,ChildDiscarded=function(n:f.Menu,o:f.Widget)m(n)end,GenerateState=function(n:f.Menu)if n
.state.isOpened==nil then n.state.isOpened=g._widgetState(n,'isOpened',false)end end,UpdateState=function(n:f.Menu)local
o=n.ChildContainer::ScrollingFrame if n.state.isOpened.value then n.lastOpenedTick=g._cycleTick+1 n.ButtonColors.
Transparency=g._config.HeaderTransparency o.Visible=true m(n)else n.lastClosedTick=g._cycleTick+1 n.ButtonColors.
Transparency=1 o.Visible=false end end,Discard=function(n:f.Menu)if i then local o=n.parentWidget::f.Menu local p=table.
find(j,o)if p then l(p)if#j~=0 then k=o i=true end end end n.Instance:Destroy()n.ChildContainer:Destroy()h.discardState(
n)end}::f.WidgetClass)g.WidgetConstructor('MenuItem',{hasState=false,hasChildren=false,Args={Text=1,KeyCode=2,
ModifierKey=3},Events={clicked=h.EVENTS.click(function(n:f.Widget)return n.Instance end),hovered=h.EVENTS.hover(function
(n:f.Widget)return n.Instance end)},Generate=function(n:f.MenuItem)local o=Instance.new'TextButton'o.Name=
'Iris_MenuItem'o.AutomaticSize=Enum.AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.BackgroundTransparency=1 o.
BorderSizePixel=0 o.Text=''o.AutoButtonColor=false local p=h.UIPadding(o,g._config.FramePadding)p.PaddingTop=p.
PaddingTop-UDim.new(0,1)h.UIListLayout(o,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X))h.
applyInteractionHighlights('Background',o,o,{Color=g._config.HeaderColor,Transparency=1,HoveredColor=g._config.
HeaderHoveredColor,HoveredTransparency=g._config.HeaderHoveredTransparency,ActiveColor=g._config.HeaderHoveredColor,
ActiveTransparency=g._config.HeaderHoveredTransparency})h.applyButtonClick(o,function()l()end)h.applyMouseEnter(o,
function()local q=n.parentWidget::f.Menu if i and k and k~=q then local r=table.find(j,q)l(r)k=q i=true end end)local q=
Instance.new'TextLabel'q.Name='TextLabel'q.AutomaticSize=Enum.AutomaticSize.XY q.BackgroundTransparency=1 q.
BorderSizePixel=0 h.applyTextStyle(q)q.Parent=o local r=Instance.new'TextLabel'r.Name='Shortcut'r.AutomaticSize=Enum.
AutomaticSize.XY r.BackgroundTransparency=1 r.BorderSizePixel=0 r.LayoutOrder=1 h.applyTextStyle(r)r.Text=''r.TextColor3
=g._config.TextDisabledColor r.TextTransparency=g._config.TextDisabledTransparency r.Parent=o return o end,Update=
function(n:f.MenuItem)local o=n.Instance::TextButton local p:TextLabel,q:TextLabel=o.TextLabel,o.Shortcut p.Text=n.
arguments.Text if n.arguments.KeyCode then if n.arguments.ModifierKey then q.Text=n.arguments.ModifierKey.Name..' + '..n
.arguments.KeyCode.Name else q.Text=n.arguments.KeyCode.Name end end end,Discard=function(n:f.MenuItem)n.Instance:
Destroy()end}::f.WidgetClass)g.WidgetConstructor('MenuToggle',{hasState=true,hasChildren=false,Args={Text=1,KeyCode=2,
ModifierKey=3},Events={checked={Init=function(n:f.MenuToggle)end,Get=function(n:f.MenuToggle):boolean return n.
lastCheckedTick==g._cycleTick end},unchecked={Init=function(n:f.MenuToggle)end,Get=function(n:f.MenuToggle):boolean
return n.lastUncheckedTick==g._cycleTick end},hovered=h.EVENTS.hover(function(n:f.Widget)return n.Instance end)},
Generate=function(n:f.MenuToggle)local o=Instance.new'TextButton'o.Name='Iris_MenuToggle'o.AutomaticSize=Enum.
AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.BackgroundTransparency=1 o.BorderSizePixel=0 o.Text=''o.AutoButtonColor=
false local p=h.UIPadding(o,g._config.FramePadding)p.PaddingTop=p.PaddingTop-UDim.new(0,1)h.UIListLayout(o,Enum.
FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center h.
applyInteractionHighlights('Background',o,o,{Color=g._config.HeaderColor,Transparency=1,HoveredColor=g._config.
HeaderHoveredColor,HoveredTransparency=g._config.HeaderHoveredTransparency,ActiveColor=g._config.HeaderHoveredColor,
ActiveTransparency=g._config.HeaderHoveredTransparency})h.applyButtonClick(o,function()n.state.isChecked:set(not n.state
.isChecked.value)l()end)h.applyMouseEnter(o,function()local q=n.parentWidget::f.Menu if i and k and k~=q then local r=
table.find(j,q)l(r)k=q i=true end end)local q=Instance.new'TextLabel'q.Name='TextLabel'q.AutomaticSize=Enum.
AutomaticSize.XY q.BackgroundTransparency=1 q.BorderSizePixel=0 h.applyTextStyle(q)q.Parent=o local r=Instance.new
'TextLabel'r.Name='Shortcut'r.AutomaticSize=Enum.AutomaticSize.XY r.BackgroundTransparency=1 r.BorderSizePixel=0 r.
LayoutOrder=1 h.applyTextStyle(r)r.Text=''r.TextColor3=g._config.TextDisabledColor r.TextTransparency=g._config.
TextDisabledTransparency r.Parent=o local s=g._config.TextSize+2*g._config.FramePadding.Y local t=math.round(0.2*s)local
u,v=s-2*t,Instance.new'ImageLabel'v.Name='Icon'v.Size=UDim2.fromOffset(u,u)v.BackgroundTransparency=1 v.BorderSizePixel=
0 v.ImageColor3=g._config.TextColor v.ImageTransparency=g._config.TextTransparency v.Image=h.ICONS.CHECKMARK v.
LayoutOrder=2 v.Parent=o return o end,GenerateState=function(n:f.MenuToggle)if n.state.isChecked==nil then n.state.
isChecked=g._widgetState(n,'isChecked',false)end end,Update=function(n:f.MenuToggle)local o=n.Instance::TextButton local
p:TextLabel,q:TextLabel=o.TextLabel,o.Shortcut p.Text=n.arguments.Text if n.arguments.KeyCode then if n.arguments.
ModifierKey then q.Text=n.arguments.ModifierKey.Name..' + '..n.arguments.KeyCode.Name else q.Text=n.arguments.KeyCode.
Name end end end,UpdateState=function(n:f.MenuToggle)local o=n.Instance::TextButton local p:ImageLabel=o.Icon if n.state
.isChecked.value then p.ImageTransparency=g._config.TextTransparency n.lastCheckedTick=g._cycleTick+1 else p.
ImageTransparency=1 n.lastUncheckedTick=g._cycleTick+1 end end,Discard=function(n:f.MenuToggle)n.Instance:Destroy()h.
discardState(n)end}::f.WidgetClass)end end)()end,function()local b,c,d=a(17)local e return(function(...)local f=d(c.
Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)g.WidgetConstructor('ProgressBar',{hasState=true,
hasChildren=false,Args={Text=1,Format=2},Events={hovered=h.EVENTS.hover(function(i:f.Widget)return i.Instance end),
changed={Init=function(i:f.ProgressBar)end,Get=function(i:f.ProgressBar)return i.lastChangedTick==g._cycleTick end}},
Generate=function(i:f.ProgressBar)local j=Instance.new'Frame'j.Name='Iris_ProgressBar'j.AutomaticSize=Enum.AutomaticSize
.Y j.Size=UDim2.new(g._config.ItemWidth,UDim.new())j.BackgroundTransparency=1 h.UIListLayout(j,Enum.FillDirection.
Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local k=Instance.
new'Frame'k.Name='Bar'k.AutomaticSize=Enum.AutomaticSize.Y k.Size=UDim2.new(g._config.ContentWidth,g._config.
ContentHeight)k.BackgroundColor3=g._config.FrameBgColor k.BackgroundTransparency=g._config.FrameBgTransparency k.
BorderSizePixel=0 k.ClipsDescendants=true h.applyFrameStyle(k,true)k.Parent=j local l=Instance.new'TextLabel'l.Name=
'Progress'l.AutomaticSize=Enum.AutomaticSize.Y l.Size=UDim2.new(UDim.new(0,0),g._config.ContentHeight)l.BackgroundColor3
=g._config.PlotHistogramColor l.BackgroundTransparency=g._config.PlotHistogramTransparency l.BorderSizePixel=0 h.
applyTextStyle(l)h.UIPadding(l,g._config.FramePadding)h.UICorner(l,g._config.FrameRounding)l.Text=''l.Parent=k local m=
Instance.new'TextLabel'm.Name='Value'm.AutomaticSize=Enum.AutomaticSize.XY m.Size=UDim2.new(UDim.new(0,0),g._config.
ContentHeight)m.BackgroundTransparency=1 m.BorderSizePixel=0 m.ZIndex=1 h.applyTextStyle(m)h.UIPadding(m,g._config.
FramePadding)m.Parent=k local n=Instance.new'TextLabel'n.Name='TextLabel'n.AutomaticSize=Enum.AutomaticSize.XY n.
AnchorPoint=Vector2.new(0,0.5)n.BackgroundTransparency=1 n.BorderSizePixel=0 n.LayoutOrder=1 h.applyTextStyle(n)h.
UIPadding(m,g._config.FramePadding)n.Parent=j return j end,GenerateState=function(i:f.ProgressBar)if i.state.progress==
nil then i.state.progress=g._widgetState(i,'Progress',0)end end,Update=function(i:f.ProgressBar)local j=i.Instance::
Frame local k:TextLabel,l=j.TextLabel,j.Bar::Frame local m:TextLabel=l.Value if i.arguments.Format~=nil and typeof(i.
arguments.Format)=='string'then m.Text=i.arguments.Format end k.Text=i.arguments.Text or'Progress Bar'end,UpdateState=
function(i:f.ProgressBar)local j=i.Instance::Frame local k=j.Bar::Frame local l:TextLabel,m:TextLabel,n,o=k.Progress,k.
Value,math.clamp(i.state.progress.value,0,1),k.AbsoluteSize.X local p=m.AbsoluteSize.X if o*(1-n)<p then m.AnchorPoint=
Vector2.xAxis m.Position=UDim2.fromScale(1,0)else m.AnchorPoint=Vector2.zero m.Position=UDim2.fromScale(n,0)end l.Size=
UDim2.new(UDim.new(n,0),l.Size.Height)if i.arguments.Format~=nil and typeof(i.arguments.Format)=='string'then m.Text=i.
arguments.Format else m.Text=string.format('%d%%',n*100)end i.lastChangedTick=g._cycleTick+1 end,Discard=function(i:f.
ProgressBar)i.Instance:Destroy()h.discardState(i)end}::f.WidgetClass)local function i(j:Frame,k:number)local l=Instance.
new'Frame'l.Name=tostring(k)l.AnchorPoint=Vector2.new(0.5,0.5)l.BackgroundColor3=g._config.PlotLinesColor l.
BackgroundTransparency=g._config.PlotLinesTransparency l.BorderSizePixel=0 l.Parent=j return l end local function j(k:f.
PlotLines)if k.HoveredLine then k.HoveredLine.BackgroundColor3=g._config.PlotLinesColor k.HoveredLine.
BackgroundTransparency=g._config.PlotLinesTransparency k.HoveredLine=false k.state.hovered:set(nil)end end local 
function k(l:f.PlotLines,m:true?)local n=l.Instance::Frame local o=n.Background::Frame local p,q=o.Plot::Frame,h.
getMouseLocation()local r=p.AbsolutePosition-h.GuiOffset local s=(q.X-r.X)/p.AbsoluteSize.X local t=math.ceil(s*#l.Lines
)local u:Frame?=l.Lines[t]if u then if u~=l.HoveredLine and not m then j(l)end local v:number?,w:number?=l.state.values.
value[t],l.state.values.value[t+1]if v and w then if math.floor(v)==v and math.floor(w)==w then l.Tooltip.Text=(
'%d: %d\n%d: %d'):format(t,v,t+1,w)else l.Tooltip.Text=('%d: %.3f\n%d: %.3f'):format(t,v,t+1,w)end end l.HoveredLine=u u
.BackgroundColor3=g._config.PlotLinesHoveredColor u.BackgroundTransparency=g._config.PlotLinesHoveredTransparency if m
then l.state.hovered.value={v,w}else l.state.hovered:set{v,w}end end end g.WidgetConstructor('PlotLines',{hasState=true,
hasChildren=false,Args={Text=1,Height=2,Min=3,Max=4,TextOverlay=5},Events={hovered=h.EVENTS.hover(function(l:f.Widget)
return l.Instance end)},Generate=function(l:f.PlotLines)local m=Instance.new'Frame'm.Name='Iris_PlotLines'm.Size=UDim2.
new(g._config.ItemWidth,UDim.new())m.BackgroundTransparency=1 m.BorderSizePixel=0 h.UIListLayout(m,Enum.FillDirection.
Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center local n=Instance.
new'Frame'n.Name='Background'n.Size=UDim2.new(g._config.ContentWidth,UDim.new(1,0))n.BackgroundColor3=g._config.
FrameBgColor n.BackgroundTransparency=g._config.FrameBgTransparency h.applyFrameStyle(n)n.Parent=m local o=Instance.new
'Frame'o.Name='Plot'o.Size=UDim2.fromScale(1,1)o.BackgroundTransparency=1 o.BorderSizePixel=0 o.ClipsDescendants=true o:
GetPropertyChangedSignal'AbsoluteSize':Connect(function()l.state.values.lastChangeTick=g._cycleTick g._widgets.PlotLines
.UpdateState(l)end)local p=Instance.new'TextLabel'p.Name='OverlayText'p.AutomaticSize=Enum.AutomaticSize.XY p.
AnchorPoint=Vector2.new(0.5,0)p.Size=UDim2.fromOffset(0,0)p.Position=UDim2.fromScale(0.5,0)p.BackgroundTransparency=1 p.
BorderSizePixel=0 p.ZIndex=2 h.applyTextStyle(p)p.Parent=o local q=Instance.new'TextLabel'q.Name='Iris_Tooltip'q.
AutomaticSize=Enum.AutomaticSize.XY q.Size=UDim2.fromOffset(0,0)q.BackgroundColor3=g._config.PopupBgColor q.
BackgroundTransparency=g._config.PopupBgTransparency q.BorderSizePixel=0 q.Visible=false h.applyTextStyle(q)h.UIStroke(q
,g._config.PopupBorderSize,g._config.BorderActiveColor,g._config.BorderActiveTransparency)h.UIPadding(q,g._config.
WindowPadding)if g._config.PopupRounding>0 then h.UICorner(q,g._config.PopupRounding)end local r=g._rootInstance and g.
_rootInstance:FindFirstChild'PopupScreenGui'q.Parent=r and r:FindFirstChild'TooltipContainer'l.Tooltip=q h.
applyMouseMoved(o,function()k(l)end)h.applyMouseLeave(o,function()j(l)end)o.Parent=n l.Lines={}l.HoveredLine=false local
s=Instance.new'TextLabel's.Name='TextLabel's.AutomaticSize=Enum.AutomaticSize.XY s.Size=UDim2.fromOffset(0,0)s.
BackgroundTransparency=1 s.BorderSizePixel=0 s.ZIndex=3 s.LayoutOrder=3 h.applyTextStyle(s)s.Parent=m return m end,
GenerateState=function(l:f.PlotLines)if l.state.values==nil then l.state.values=g._widgetState(l,'values',{0,1})end if l
.state.hovered==nil then l.state.hovered=g._widgetState(l,'hovered',nil)end end,Update=function(l:f.PlotLines)local m=l.
Instance::Frame local n:TextLabel,o=m.TextLabel,m.Background::Frame local p=o.Plot::Frame local q:TextLabel=p.
OverlayText n.Text=l.arguments.Text or'Plot Lines'q.Text=l.arguments.TextOverlay or''m.Size=UDim2.new(1,0,0,l.arguments.
Height or 0)end,UpdateState=function(l:f.PlotLines)if l.state.hovered.lastChangeTick==g._cycleTick then if l.state.
hovered.value then l.Tooltip.Visible=true else l.Tooltip.Visible=false end end if l.state.values.lastChangeTick==g.
_cycleTick then local m=l.Instance::Frame local n=m.Background::Frame local o,p=n.Plot::Frame,l.state.values.value local
q,r,s,t=#p-1,#l.Lines,l.arguments.Min or math.huge,l.arguments.Max or-math.huge if s==nil or t==nil then for u,v in p do
s=math.min(s,v)t=math.max(t,v)end end if r<q then for u=r+1,q do table.insert(l.Lines,i(o,u))end elseif r>q then for u=q
+1,r do local v=table.remove(l.Lines)if v then v:Destroy()end end end local u,v=t-s,o.AbsoluteSize for w=1,q do local x,
y=p[w],p[w+1]local z,A=v*Vector2.new((w-1)/q,(t-x)/u),v*Vector2.new(w/q,(t-y)/u)local B=(z+A)/2 l.Lines[w].Size=UDim2.
fromOffset((A-z).Magnitude+1,1)l.Lines[w].Position=UDim2.fromOffset(B.X,B.Y)l.Lines[w].Rotation=math.atan2(A.Y-z.Y,A.X-z
.X)*(180/math.pi)end if l.HoveredLine then k(l,true)end end end,Discard=function(l:f.PlotLines)l.Instance:Destroy()l.
Tooltip:Destroy()h.discardState(l)end}::f.WidgetClass)local function l(m:Frame,n:number)local o=Instance.new'Frame'o.
Name=tostring(n)o.BackgroundColor3=g._config.PlotHistogramColor o.BackgroundTransparency=g._config.
PlotHistogramTransparency o.BorderSizePixel=0 o.Parent=m return o end local function m(n:f.PlotHistogram)if n.
HoveredBlock then n.HoveredBlock.BackgroundColor3=g._config.PlotHistogramColor n.HoveredBlock.BackgroundTransparency=g.
_config.PlotHistogramTransparency n.HoveredBlock=false n.state.hovered:set(nil)end end local function n(o:f.
PlotHistogram,p:true?)local q=o.Instance::Frame local r=q.Background::Frame local s,t=r.Plot::Frame,h.getMouseLocation()
local u=s.AbsolutePosition-h.GuiOffset local v=(t.X-u.X)/s.AbsoluteSize.X local w=math.ceil(v*#o.Blocks)local x:Frame?=o
.Blocks[w]if x then if x~=o.HoveredBlock and not p then m(o)end local y:number?=o.state.values.value[w]if y then o.
Tooltip.Text=if math.floor(y)==y then('%d: %d'):format(w,y)else('%d: %.3f'):format(w,y)end o.HoveredBlock=x x.
BackgroundColor3=g._config.PlotHistogramHoveredColor x.BackgroundTransparency=g._config.PlotHistogramHoveredTransparency
if p then o.state.hovered.value=y else o.state.hovered:set(y)end end end g.WidgetConstructor('PlotHistogram',{hasState=
true,hasChildren=false,Args={Text=1,Height=2,Min=3,Max=4,TextOverlay=5,BaseLine=6},Events={hovered=h.EVENTS.hover(
function(o:f.Widget)return o.Instance end)},Generate=function(o:f.PlotHistogram)local p=Instance.new'Frame'p.Name=
'Iris_PlotHistogram'p.Size=UDim2.new(g._config.ItemWidth,UDim.new())p.BackgroundTransparency=1 p.BorderSizePixel=0 h.
UIListLayout(p,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.
VerticalAlignment.Center local q=Instance.new'Frame'q.Name='Background'q.Size=UDim2.new(g._config.ContentWidth,UDim.new(
1,0))q.BackgroundColor3=g._config.FrameBgColor q.BackgroundTransparency=g._config.FrameBgTransparency h.applyFrameStyle(
q)local r=(q::any).UIPadding r.PaddingRight=UDim.new(0,g._config.FramePadding.X-1)q.Parent=p local s=Instance.new'Frame'
s.Name='Plot's.Size=UDim2.fromScale(1,1)s.BackgroundTransparency=1 s.BorderSizePixel=0 s.ClipsDescendants=true local t=
Instance.new'TextLabel't.Name='OverlayText't.AutomaticSize=Enum.AutomaticSize.XY t.AnchorPoint=Vector2.new(0.5,0)t.Size=
UDim2.fromOffset(0,0)t.Position=UDim2.fromScale(0.5,0)t.BackgroundTransparency=1 t.BorderSizePixel=0 t.ZIndex=2 h.
applyTextStyle(t)t.Parent=s local u=Instance.new'TextLabel'u.Name='Iris_Tooltip'u.AutomaticSize=Enum.AutomaticSize.XY u.
Size=UDim2.fromOffset(0,0)u.BackgroundColor3=g._config.PopupBgColor u.BackgroundTransparency=g._config.
PopupBgTransparency u.BorderSizePixel=0 u.Visible=false h.applyTextStyle(u)h.UIStroke(u,g._config.PopupBorderSize,g.
_config.BorderActiveColor,g._config.BorderActiveTransparency)h.UIPadding(u,g._config.WindowPadding)if g._config.
PopupRounding>0 then h.UICorner(u,g._config.PopupRounding)end local v=g._rootInstance and g._rootInstance:FindFirstChild
'PopupScreenGui'u.Parent=v and v:FindFirstChild'TooltipContainer'o.Tooltip=u h.applyMouseMoved(s,function()n(o)end)h.
applyMouseLeave(s,function()m(o)end)s.Parent=q o.Blocks={}o.HoveredBlock=false local w=Instance.new'TextLabel'w.Name=
'TextLabel'w.AutomaticSize=Enum.AutomaticSize.XY w.Size=UDim2.fromOffset(0,0)w.BackgroundTransparency=1 w.
BorderSizePixel=0 w.ZIndex=3 w.LayoutOrder=3 h.applyTextStyle(w)w.Parent=p return p end,GenerateState=function(o:f.
PlotHistogram)if o.state.values==nil then o.state.values=g._widgetState(o,'values',{1})end if o.state.hovered==nil then
o.state.hovered=g._widgetState(o,'hovered',nil)end end,Update=function(o:f.PlotHistogram)local p=o.Instance::Frame local
q:TextLabel,r=p.TextLabel,p.Background::Frame local s=r.Plot::Frame local t:TextLabel=s.OverlayText q.Text=o.arguments.
Text or'Plot Histogram't.Text=o.arguments.TextOverlay or''p.Size=UDim2.new(1,0,0,o.arguments.Height or 0)end,UpdateState
=function(o:f.PlotHistogram)if o.state.hovered.lastChangeTick==g._cycleTick then if o.state.hovered.value then o.Tooltip
.Visible=true else o.Tooltip.Visible=false end end if o.state.values.lastChangeTick==g._cycleTick then local p=o.
Instance::Frame local q=p.Background::Frame local r,s=q.Plot::Frame,o.state.values.value local t,u,v,w,x=#s,#o.Blocks,o.
arguments.Min or math.huge,o.arguments.Max or-math.huge,o.arguments.BaseLine or 0 if v==nil or w==nil then for y,z in s
do v=math.min(v or z,z)w=math.max(w or z,z)end end if u<t then for y=u+1,t do table.insert(o.Blocks,l(r,y))end elseif u>
t then for y=t+1,u do local z=table.remove(o.Blocks)if z then z:Destroy()end end end local y,z=w-v,UDim.new(1/t,-1)for A
=1,t do local B=s[A]if B>=0 then o.Blocks[A].Size=UDim2.new(z,UDim.new((B-x)/y))o.Blocks[A].Position=UDim2.fromScale((A-
1)/t,(w-B)/y)else o.Blocks[A].Size=UDim2.new(z,UDim.new((x-B)/y))o.Blocks[A].Position=UDim2.fromScale((A-1)/t,(w-x)/y)
end end if o.HoveredBlock then n(o,true)end end end,Discard=function(o:f.PlotHistogram)o.Instance:Destroy()o.Tooltip:
Destroy()h.discardState(o)end}::f.WidgetClass)end end)()end,function()local b,c,d=a(18)local e return(function(...)local
f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)g.WidgetConstructor('RadioButton',{hasState=
true,hasChildren=false,Args={Text=1,Index=2},Events={selected={Init=function(i:f.RadioButton)end,Get=function(i:f.
RadioButton)return i.lastSelectedTick==g._cycleTick end},unselected={Init=function(i:f.RadioButton)end,Get=function(i:f.
RadioButton)return i.lastUnselectedTick==g._cycleTick end},active={Init=function(i:f.RadioButton)end,Get=function(i:f.
RadioButton)return i.state.index.value==i.arguments.Index end},hovered=h.EVENTS.hover(function(i:f.Widget)return i.
Instance end)},Generate=function(i:f.RadioButton)local j=Instance.new'TextButton'j.Name='Iris_RadioButton'j.
AutomaticSize=Enum.AutomaticSize.XY j.Size=UDim2.fromOffset(0,0)j.BackgroundTransparency=1 j.BorderSizePixel=0 j.Text=''
j.AutoButtonColor=false h.UIListLayout(j,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).
VerticalAlignment=Enum.VerticalAlignment.Center local k,l=g._config.TextSize+2*(g._config.FramePadding.Y-1),Instance.new
'Frame'l.Name='Button'l.Size=UDim2.fromOffset(k,k)l.BackgroundColor3=g._config.FrameBgColor l.BackgroundTransparency=g.
_config.FrameBgTransparency l.Parent=j h.UICorner(l)h.UIPadding(l,Vector2.new(math.max(1,math.floor(k/5)),math.max(1,
math.floor(k/5))))local m=Instance.new'Frame'm.Name='Circle'm.Size=UDim2.fromScale(1,1)m.BackgroundColor3=g._config.
CheckMarkColor m.BackgroundTransparency=g._config.CheckMarkTransparency h.UICorner(m)m.Parent=l h.
applyInteractionHighlights('Background',j,l,{Color=g._config.FrameBgColor,Transparency=g._config.FrameBgTransparency,
HoveredColor=g._config.FrameBgHoveredColor,HoveredTransparency=g._config.FrameBgHoveredTransparency,ActiveColor=g.
_config.FrameBgActiveColor,ActiveTransparency=g._config.FrameBgActiveTransparency})h.applyButtonClick(j,function()i.
state.index:set(i.arguments.Index)end)local n=Instance.new'TextLabel'n.Name='TextLabel'n.AutomaticSize=Enum.
AutomaticSize.XY n.BackgroundTransparency=1 n.BorderSizePixel=0 n.LayoutOrder=1 h.applyTextStyle(n)n.Parent=j return j
end,Update=function(i:f.RadioButton)local j=i.Instance::TextButton local k:TextLabel=j.TextLabel k.Text=i.arguments.Text
or'Radio Button'if i.state then i.state.index.lastChangeTick=g._cycleTick g._widgets[i.type].UpdateState(i)end end,
Discard=function(i:f.RadioButton)i.Instance:Destroy()h.discardState(i)end,GenerateState=function(i:f.RadioButton)if i.
state.index==nil then i.state.index=g._widgetState(i,'index',i.arguments.Index)end end,UpdateState=function(i:f.
RadioButton)local j=i.Instance::TextButton local k=j.Button::Frame local l:Frame=k.Circle if i.state.index.value==i.
arguments.Index then l.BackgroundTransparency=g._config.CheckMarkTransparency i.lastSelectedTick=g._cycleTick+1 else l.
BackgroundTransparency=1 i.lastUnselectedTick=g._cycleTick+1 end end}::f.WidgetClass)end end)()end,function()local b,c,d
=a(19)local e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)local i
:number=0 g.WidgetConstructor('Root',{hasState=false,hasChildren=true,Args={},Events={},Generate=function(j:f.Root)local
k=Instance.new'Folder'k.Name='Iris_Root'local l if g._config.UseScreenGUIs then l=Instance.new'ScreenGui'l.ResetOnSpawn=
false l.ZIndexBehavior=Enum.ZIndexBehavior.Sibling l.ScreenInsets=g._config.ScreenInsets l.IgnoreGuiInset=g._config.
IgnoreGuiInset l.DisplayOrder=g._config.DisplayOrderOffset else l=Instance.new'Frame'l.AnchorPoint=Vector2.new(0.5,0.5)l
.Position=UDim2.fromScale(0.5,0.5)l.Size=UDim2.fromScale(1,1)l.BackgroundTransparency=1 l.ZIndex=g._config.
DisplayOrderOffset end l.Name='PseudoWindowScreenGui'l.Parent=k local m if g._config.UseScreenGUIs then m=Instance.new
'ScreenGui'm.ResetOnSpawn=false m.ZIndexBehavior=Enum.ZIndexBehavior.Sibling m.DisplayOrder=g._config.DisplayOrderOffset
+1024 m.ScreenInsets=g._config.ScreenInsets m.IgnoreGuiInset=g._config.IgnoreGuiInset else m=Instance.new'Frame'm.
AnchorPoint=Vector2.new(0.5,0.5)m.Position=UDim2.fromScale(0.5,0.5)m.Size=UDim2.fromScale(1,1)m.BackgroundTransparency=1
m.ZIndex=g._config.DisplayOrderOffset+1024 end m.Name='PopupScreenGui'm.Parent=k local n=Instance.new'Frame'n.Name=
'TooltipContainer'n.AutomaticSize=Enum.AutomaticSize.XY n.Size=UDim2.fromOffset(0,0)n.BackgroundTransparency=1 n.
BorderSizePixel=0 h.UIListLayout(n,Enum.FillDirection.Vertical,UDim.new(0,g._config.PopupBorderSize))n.Parent=m local o=
Instance.new'Frame'o.Name='MenuBarContainer'o.AutomaticSize=Enum.AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.
BackgroundTransparency=1 o.BorderSizePixel=0 o.Parent=m local p=Instance.new'Frame'p.Name='PseudoWindow'p.AutomaticSize=
Enum.AutomaticSize.XY p.Size=UDim2.new(0,0,0,0)p.Position=UDim2.fromOffset(0,22)p.BackgroundTransparency=g._config.
WindowBgTransparency p.BackgroundColor3=g._config.WindowBgColor p.BorderSizePixel=g._config.WindowBorderSize p.
BorderColor3=g._config.BorderColor p.Selectable=false p.SelectionGroup=true p.SelectionBehaviorUp=Enum.SelectionBehavior
.Stop p.SelectionBehaviorDown=Enum.SelectionBehavior.Stop p.SelectionBehaviorLeft=Enum.SelectionBehavior.Stop p.
SelectionBehaviorRight=Enum.SelectionBehavior.Stop p.Visible=false h.UIPadding(p,g._config.WindowPadding)h.UIListLayout(
p,Enum.FillDirection.Vertical,UDim.new(0,g._config.ItemSpacing.Y))p.Parent=l return k end,Update=function(j:f.Root)if i>
0 then local k=j.Instance::any local l=k.PseudoWindowScreenGui::any local m:Frame=l.PseudoWindow m.Visible=true end end,
Discard=function(j:f.Root)i=0 j.Instance:Destroy()end,ChildAdded=function(j:f.Root,k:f.Widget)local l=j.Instance::any if
k.type=='Window'then return j.Instance elseif k.type=='Tooltip'then return l.PopupScreenGui.TooltipContainer elseif k.
type=='MenuBar'then return l.PopupScreenGui.MenuBarContainer else local m=l.PseudoWindowScreenGui::any local n:Frame=m.
PseudoWindow i+=1 n.Visible=true return n end end,ChildDiscarded=function(j:f.Root,k:f.Widget)if k.type~='Window'and k.
type~='Tooltip'and k.type~='MenuBar'then i-=1 if i==0 then local l=j.Instance::any local m=l.PseudoWindowScreenGui::any
local n:Frame=m.PseudoWindow n.Visible=false end end end}::f.WidgetClass)end end)()end,function()local b,c,d=a(20)local
e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)local function i(j:
f.TabBar,k:number)if j.state.index.value>0 then return end j.state.index:set(k)end local function j(k:f.TabBar,l:number)
if k.state.index.value~=l then return end for m=l-1,1,-1 do if k.Tabs[m].state.isOpened.value==true then k.state.index:
set(m)return end end for m=l,#k.Tabs do if k.Tabs[m].state.isOpened.value==true then k.state.index:set(m)return end end
k.state.index:set(0)end g.WidgetConstructor('TabBar',{hasState=true,hasChildren=true,Args={},Events={},Generate=function
(k:f.TabBar)local l=Instance.new'Frame'l.Name='Iris_TabBar'l.AutomaticSize=Enum.AutomaticSize.Y l.Size=UDim2.fromScale(1
,0)l.BackgroundTransparency=1 l.BorderSizePixel=0 h.UIListLayout(l,Enum.FillDirection.Vertical,UDim.new()).
VerticalAlignment=Enum.VerticalAlignment.Bottom local m=Instance.new'Frame'm.Name='Bar'm.AutomaticSize=Enum.
AutomaticSize.Y m.Size=UDim2.fromScale(1,0)m.BackgroundTransparency=1 m.BorderSizePixel=0 h.UIListLayout(m,Enum.
FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X))m.Parent=l local n=Instance.new'Frame'n.Name=
'Underline'n.Size=UDim2.new(1,0,0,1)n.BackgroundColor3=g._config.TabActiveColor n.BackgroundTransparency=g._config.
TabActiveTransparency n.BorderSizePixel=0 n.LayoutOrder=1 n.Parent=l local o=Instance.new'Frame'o.Name='TabContainer'o.
AutomaticSize=Enum.AutomaticSize.Y o.Size=UDim2.fromScale(1,0)o.BackgroundTransparency=1 o.BorderSizePixel=0 o.
LayoutOrder=2 o.ClipsDescendants=true o.Parent=l k.ChildContainer=o k.Tabs={}return l end,Update=function(k:f.TabBar)end
,ChildAdded=function(k:f.TabBar,l:f.Tab)assert(l.type=='Tab','Only Iris.Tab can be parented to Iris.TabBar.')local m=k.
Instance::Frame l.ChildContainer.Parent=k.ChildContainer l.Index=#k.Tabs+1 k.state.index.ConnectedWidgets[l.ID]=l table.
insert(k.Tabs,l)return m.Bar end,ChildDiscarded=function(k:f.TabBar,l:f.Tab)local m=l.Index table.remove(k.Tabs,m)for n=
m,#k.Tabs do k.Tabs[n].Index=n end j(k,m)end,GenerateState=function(k:f.Tab)if k.state.index==nil then k.state.index=g.
_widgetState(k,'index',1)end end,UpdateState=function(k:f.Tab)end,Discard=function(k:f.TabBar)k.Instance:Destroy()end}::
f.WidgetClass)g.WidgetConstructor('Tab',{hasState=true,hasChildren=true,Args={Text=1,Hideable=2},Events={clicked=h.
EVENTS.click(function(k:f.Widget)return k.Instance end),hovered=h.EVENTS.hover(function(k:f.Widget)return k.Instance end
),selected={Init=function(k:f.Tab)end,Get=function(k:f.Tab)return k.lastSelectedTick==g._cycleTick end},unselected={Init
=function(k:f.Tab)end,Get=function(k:f.Tab)return k.lastUnselectedTick==g._cycleTick end},active={Init=function(k:f.Tab)
end,Get=function(k:f.Tab)return k.state.index.value==k.Index end},opened={Init=function(k:f.Tab)end,Get=function(k:f.Tab
)return k.lastOpenedTick==g._cycleTick end},closed={Init=function(k:f.Tab)end,Get=function(k:f.Tab)return k.
lastClosedTick==g._cycleTick end}},Generate=function(k:f.Tab)local l=Instance.new'TextButton'l.Name='Iris_Tab'l.
AutomaticSize=Enum.AutomaticSize.XY l.BackgroundColor3=g._config.TabColor l.BackgroundTransparency=g._config.
TabTransparency l.BorderSizePixel=0 l.Text=''l.AutoButtonColor=false k.ButtonColors={Color=g._config.TabColor,
Transparency=g._config.TabTransparency,HoveredColor=g._config.TabHoveredColor,HoveredTransparency=g._config.
TabHoveredTransparency,ActiveColor=g._config.TabActiveColor,ActiveTransparency=g._config.TabActiveTransparency}h.
UIPadding(l,Vector2.new(g._config.FramePadding.X,0))h.applyFrameStyle(l,true,true)h.UIListLayout(l,Enum.FillDirection.
Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.VerticalAlignment.Center h.
applyInteractionHighlights('Background',l,l,k.ButtonColors)h.applyButtonClick(l,function()k.state.index:set(k.Index)end)
local m=Instance.new'TextLabel'm.Name='TextLabel'm.AutomaticSize=Enum.AutomaticSize.XY m.BackgroundTransparency=1 m.
BorderSizePixel=0 h.applyTextStyle(m)h.UIPadding(m,Vector2.new(0,g._config.FramePadding.Y))m.Parent=l local n,o=g.
_config.TextSize+((g._config.FramePadding.Y-1)*2),Instance.new'TextButton'o.Name='CloseButton'o.Size=UDim2.fromOffset(n,
n)o.BackgroundTransparency=1 o.BorderSizePixel=0 o.Text=''o.AutoButtonColor=false o.LayoutOrder=1 h.UICorner(o)h.
applyButtonClick(o,function()k.state.isOpened:set(false)j(k.parentWidget,k.Index)end)h.applyInteractionHighlights(
'Background',o,o,{Color=g._config.TabColor,Transparency=1,HoveredColor=g._config.ButtonHoveredColor,HoveredTransparency=
g._config.ButtonHoveredTransparency,ActiveColor=g._config.ButtonActiveColor,ActiveTransparency=g._config.
ButtonActiveTransparency})o.Parent=l local p=Instance.new'ImageLabel'p.Name='Icon'p.AnchorPoint=Vector2.new(0.5,0.5)p.
Position=UDim2.fromScale(0.5,0.5)p.Size=UDim2.fromOffset(math.floor(0.7*n),math.floor(0.7*n))p.BackgroundTransparency=1
p.BorderSizePixel=0 p.Image=h.ICONS.MULTIPLICATION_SIGN p.ImageTransparency=1 h.applyInteractionHighlights('Image',l,p,{
Color=g._config.TextColor,Transparency=1,HoveredColor=g._config.TextColor,HoveredTransparency=g._config.TextTransparency
,ActiveColor=g._config.TextColor,ActiveTransparency=g._config.TextTransparency})p.Parent=o local q=Instance.new'Frame'q.
Name='TabContainer'q.AutomaticSize=Enum.AutomaticSize.Y q.Size=UDim2.fromScale(1,0)q.BackgroundTransparency=1 q.
BorderSizePixel=0 q.ClipsDescendants=true h.UIListLayout(q,Enum.FillDirection.Vertical,UDim.new(0,g._config.ItemSpacing.
Y))h.UIPadding(q,Vector2.new(0,g._config.ItemSpacing.Y)).PaddingBottom=UDim.new()k.ChildContainer=q return l end,Update=
function(k:f.Tab)local l=k.Instance::TextButton local m:TextLabel,n:TextButton=l.TextLabel,l.CloseButton m.Text=k.
arguments.Text n.Visible=if k.arguments.Hideable==true then true else false end,ChildAdded=function(k:f.Tab,l:f.Widget)
return k.ChildContainer end,GenerateState=function(k:f.Tab)k.state.index=k.parentWidget.state.index k.state.index.
ConnectedWidgets[k.ID]=k if k.state.isOpened==nil then k.state.isOpened=g._widgetState(k,'isOpened',true)end end,
UpdateState=function(k:f.Tab)local l,m=k.Instance::TextButton,k.ChildContainer::Frame if k.state.isOpened.lastChangeTick
==g._cycleTick then if k.state.isOpened.value==true then k.lastOpenedTick=g._cycleTick+1 i(k.parentWidget,k.Index)l.
Visible=true else k.lastClosedTick=g._cycleTick+1 j(k.parentWidget,k.Index)l.Visible=false end end if k.state.index.
lastChangeTick==g._cycleTick then if k.state.index.value==k.Index then k.ButtonColors.Color=g._config.TabActiveColor k.
ButtonColors.Transparency=g._config.TabActiveTransparency l.BackgroundColor3=g._config.TabActiveColor l.
BackgroundTransparency=g._config.TabActiveTransparency m.Visible=true k.lastSelectedTick=g._cycleTick+1 else k.
ButtonColors.Color=g._config.TabColor k.ButtonColors.Transparency=g._config.TabTransparency l.BackgroundColor3=g._config
.TabColor l.BackgroundTransparency=g._config.TabTransparency m.Visible=false k.lastUnselectedTick=g._cycleTick+1 end end
end,Discard=function(k:f.Tab)if k.state.isOpened.value==true then j(k.parentWidget,k.Index)end k.Instance:Destroy()k.
ChildContainer:Destroy()h.discardState(k)end}::f.WidgetClass)end end)()end,function()local b,c,d=a(21)local e return(
function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)local i:{[f.ID]:f.Table},j:{
[f.Table]:{boolean}},k,l,m,n,o,p:f.Table?={},{},false,0,-1,-1,0 local function q(r:f.Table,s:number)local t=0 for u,v in
r._cellInstances do local w=v[s]for x,y in w:GetChildren()do if y:IsA'GuiObject'then t=math.max(t,y.AbsoluteSize.X)end
end end r._minWidths[s]=t+2*g._config.CellPadding.X end table.insert(g._postCycleCallbacks,function()for r,s in i do for
t,u in s._rowCycles do if u<g._cycleTick-1 then local v,w=s._rowInstances[t],s._rowBorders[t-1]if v~=nil then v:Destroy(
)end if w~=nil then w:Destroy()end s._rowInstances[t]=nil s._rowBorders[t-1]=nil s._cellInstances[t]=nil s._rowCycles[t]
=nil end end s._rowIndex=1 s._columnIndex=1 local t=s.Instance::Frame local u:Frame=t.BorderContainer u.Size=UDim2.new(1
,0,0,s._rowContainer.AbsoluteSize.Y)s._columnBorders[0].Size=UDim2.fromOffset(5,s._rowContainer.AbsoluteSize.Y)end for r
,s in j do local t=false for u,v in s do q(r,u)t=true end if t then table.clear(s)g._widgets.Table.UpdateState(r)end end
end)local function r()if k==false or p==nil then return end local s,t,u=p.state.widths,p.arguments.NumColumns,p.Instance
::Frame local v,w,x=u.BorderContainer::Frame,p.arguments.FixedWidth,2*g._config.CellPadding.X if m==-1 then m=s.value[l]
if m==0 then m=x/u.AbsoluteSize.X end n=s.value[l+1]or-1 if n==0 then n=x/u.AbsoluteSize.X end end local y,z:number,A:
number=u.AbsolutePosition.X if l==1 then z=0 else z=math.floor(v:FindFirstChild(`Border_{l-1}`).AbsolutePosition.X+3-y)
end if l>=t-1 then A=u.AbsoluteSize.X else A=math.floor(v:FindFirstChild(`Border_{l+1}`).AbsolutePosition.X+3-y)end
local B:number=y-h.GuiOffset.X local C:number,D=math.clamp(h.getMouseLocation().X,z+B+x,A+B-x)-o,(o-B)-z local E=m/D if
w then s.value[l]=math.clamp(math.round(m+C),x,u.AbsoluteSize.X-z)else local F=E*C s.value[l]=math.clamp(m+F,0,(A-z-x)/u
.AbsoluteSize.X)if l<t then s.value[l+1]=math.clamp(n-F,0,1)end end s:set(s.value,true)end local function s(t:f.Table,u:
number)k=true p=t l=u m=-1 n=-1 o=h.getMouseLocation().X end h.registerEvent('InputChanged',function()if not g._started
then return end r()end)h.registerEvent('InputEnded',function(t:InputObject)if not g._started then return end if t.
UserInputType==Enum.UserInputType.MouseButton1 and k then k=false p=nil l=0 m=-1 n=-1 o=0 end end)local function t(u:f.
Table,v:number,w:UDim,x:boolean)local y:TextButton if x then y=Instance.new'TextButton'y.Text=''y.AutoButtonColor=false
else y=(Instance.new'Frame'::GuiObject)::TextButton end y.Name=`Cell_{v}`y.AutomaticSize=Enum.AutomaticSize.Y y.Size=
UDim2.new(w,UDim.new())y.BackgroundTransparency=1 y.ZIndex=v y.LayoutOrder=v y.ClipsDescendants=true if x then h.
applyInteractionHighlights('Background',y,y,{Color=g._config.HeaderColor,Transparency=1,HoveredColor=g._config.
HeaderHoveredColor,HoveredTransparency=g._config.HeaderHoveredTransparency,ActiveColor=g._config.HeaderActiveColor,
ActiveTransparency=g._config.HeaderActiveTransparency})end h.UIPadding(y,g._config.CellPadding)h.UIListLayout(y,Enum.
FillDirection.Vertical,UDim.new())h.UISizeConstraint(y,Vector2.new(2*g._config.CellPadding.X,0))return y end local 
function u(v:f.Table,w:number,x:'Light'|'Strong')local y=Instance.new'ImageButton'y.Name=`Border_{w}`y.Size=UDim2.new(0,
5,1,0)y.BackgroundTransparency=1 y.Image=''y.ImageTransparency=1 y.AutoButtonColor=false y.ZIndex=w y.LayoutOrder=2*w
local z,A=if w==v.arguments.NumColumns then 3 else 2,Instance.new'Frame'A.Name='Line'A.Size=UDim2.new(0,1,1,0)A.Position
=UDim2.fromOffset(z,0)A.BackgroundColor3=g._config[`TableBorder{x}Color`]A.BackgroundTransparency=g._config[`TableBorder{
x}Transparency`]A.BorderSizePixel=0 A.Parent=y local B=Instance.new'Frame'B.Name='Hover'B.Position=UDim2.fromOffset(z,0)
B.Size=UDim2.new(0,1,1,0)B.BackgroundColor3=g._config[`TableBorder{x}Color`]B.BackgroundTransparency=g._config[`TableBorder{
x}Transparency`]B.BorderSizePixel=0 B.Visible=v.arguments.Resizable B.Parent=y h.applyInteractionHighlights('Background'
,y,B,{Color=g._config.ResizeGripColor,Transparency=1,HoveredColor=g._config.ResizeGripHoveredColor,HoveredTransparency=g
._config.ResizeGripHoveredTransparency,ActiveColor=g._config.ResizeGripActiveColor,ActiveTransparency=g._config.
ResizeGripActiveTransparency})h.applyButtonDown(y,function()if v.arguments.Resizable then s(v,w)end end)return y end
local function v(w:f.Table,x:number)local y:Frame=Instance.new'Frame'y.Name=`Row_{x}`y.AutomaticSize=Enum.AutomaticSize.
Y y.Size=UDim2.fromScale(1,0)if x==0 then y.BackgroundColor3=g._config.TableHeaderColor y.BackgroundTransparency=g.
_config.TableHeaderTransparency elseif w.arguments.RowBackground==true then if(x%2)==0 then y.BackgroundColor3=g._config
.TableRowBgAltColor y.BackgroundTransparency=g._config.TableRowBgAltTransparency else y.BackgroundColor3=g._config.
TableRowBgColor y.BackgroundTransparency=g._config.TableRowBgTransparency end else y.BackgroundTransparency=1 end y.
BorderSizePixel=0 y.ZIndex=2*x-1 y.LayoutOrder=2*x-1 y.ClipsDescendants=true h.UIListLayout(y,Enum.FillDirection.
Horizontal,UDim.new())w._cellInstances[x]=table.create(w.arguments.NumColumns)for z=1,w.arguments.NumColumns do local A=
t(w,z,w._widths[z],x==0)A.Parent=y w._cellInstances[x][z]=A end w._rowInstances[x]=y return y end local function w(x:f.
Table,y:number,z:'Light'|'Strong')local A=Instance.new'Frame'A.Name=`Border_{y}`A.Size=UDim2.fromScale(1,0)A.
BackgroundTransparency=1 A.ZIndex=2*y A.LayoutOrder=2*y local B=Instance.new'Frame'B.Name='Line'B.AnchorPoint=Vector2.
new(0,0.5)B.Size=UDim2.new(1,0,0,1)B.BackgroundColor3=g._config[`TableBorder{z}Color`]B.BackgroundTransparency=g._config
[`TableBorder{z}Transparency`]B.BorderSizePixel=0 B.Parent=A return A end g.WidgetConstructor('Table',{hasState=true,
hasChildren=true,Args={NumColumns=1,Header=2,RowBackground=3,OuterBorders=4,InnerBorders=5,Resizable=6,FixedWidth=7,
ProportionalWidth=8,LimitTableWidth=9},Events={},Generate=function(x:f.Table)i[x.ID]=x j[x]={}local y=Instance.new
'Frame'y.Name='Iris_Table'y.AutomaticSize=Enum.AutomaticSize.Y y.Size=UDim2.fromScale(1,0)y.BackgroundTransparency=1
local z=Instance.new'Frame'z.Name='RowContainer'z.AutomaticSize=Enum.AutomaticSize.Y z.Size=UDim2.fromScale(1,0)z.
BackgroundTransparency=1 z.ZIndex=1 h.UISizeConstraint(z)h.UIListLayout(z,Enum.FillDirection.Vertical,UDim.new())z.
Parent=y x._rowContainer=z local A=Instance.new'Frame'A.Name='BorderContainer'A.Size=UDim2.fromScale(1,1)A.
BackgroundTransparency=1 A.ZIndex=2 A.ClipsDescendants=true h.UISizeConstraint(A)h.UIListLayout(A,Enum.FillDirection.
Horizontal,UDim.new())h.UIStroke(A,1,g._config.TableBorderStrongColor,g._config.TableBorderStrongTransparency)A.Parent=y
x._columnIndex=1 x._rowIndex=1 x._rowInstances={}x._cellInstances={}x._rowBorders={}x._columnBorders={}x._rowCycles={}
local B,C=#g._postCycleCallbacks+1,g._cycleTick+1 g._postCycleCallbacks[B]=function()if g._cycleTick>=C then if x.
lastCycleTick~=-1 then x.state.widths.lastChangeTick=g._cycleTick g._widgets.Table.UpdateState(x)end g.
_postCycleCallbacks[B]=nil end end return y end,GenerateState=function(x:f.Table)local y=x.arguments.NumColumns if x.
state.widths==nil then local z:{number}=table.create(y,1/y)x.state.widths=g._widgetState(x,'widths',z)end x._widths=
table.create(y,UDim.new())x._minWidths=table.create(y,0)local z=x.Instance::Frame local A:Frame=z.BorderContainer x.
_cellInstances[-1]=table.create(y)for B=1,y do local C=u(x,B,'Light')C.Visible=x.arguments.InnerBorders x._columnBorders
[B]=C C.Parent=A local D=t(x,B,x._widths[B],false)local E=D:FindFirstChild'UISizeConstraint'::UISizeConstraint E.MinSize
=Vector2.new(2*g._config.CellPadding.X+(if B>1 then-2 else 0)+(if B<y then-3 else 0),0)D.LayoutOrder=2*B-1 x.
_cellInstances[-1][B]=D D.Parent=A end local B=u(x,y,'Strong')x._columnBorders[0]=B B.Parent=z end,Update=function(x:f.
Table)local y=x.arguments.NumColumns assert(y>=1,'Iris.Table must have at least one column.')if x._widths~=nil and#x.
_widths~=y then x.arguments.NumColumns=#x._widths warn'NumColumns cannot change once set. See documentation.'end for z,A
in x._rowInstances do if z==0 then A.BackgroundColor3=g._config.TableHeaderColor A.BackgroundTransparency=g._config.
TableHeaderTransparency elseif x.arguments.RowBackground==true then if(z%2)==0 then A.BackgroundColor3=g._config.
TableRowBgAltColor A.BackgroundTransparency=g._config.TableRowBgAltTransparency else A.BackgroundColor3=g._config.
TableRowBgColor A.BackgroundTransparency=g._config.TableRowBgTransparency end else A.BackgroundTransparency=1 end end
for z,A:Frame in x._rowBorders do A.Visible=x.arguments.InnerBorders end for z,A:GuiButton in x._columnBorders do A.
Visible=x.arguments.InnerBorders or x.arguments.Resizable end for z,A in x._columnBorders do local B=A:FindFirstChild
'Hover'::Frame?if B then B.Visible=x.arguments.Resizable end end if x._columnBorders[y]~=nil then x._columnBorders[y].
Visible=not x.arguments.LimitTableWidth and(x.arguments.Resizable or x.arguments.InnerBorders)x._columnBorders[0].
Visible=x.arguments.LimitTableWidth and(x.arguments.Resizable or x.arguments.OuterBorders)end local z:Frame?,A:Frame?=x.
_rowInstances[0],x._rowBorders[0]if z~=nil then z.Visible=x.arguments.Header end if A~=nil then A.Visible=x.arguments.
Header and x.arguments.InnerBorders end local B=x.Instance::Frame local C=B.BorderContainer::Frame C.UIStroke.Enabled=x.
arguments.OuterBorders for D=1,x.arguments.NumColumns do j[x][D]=true end if x._widths~=nil then g._widgets.Table.
UpdateState(x)end end,UpdateState=function(x:f.Table)local y=x.Instance::Frame local z,A,B,C,D,E,F=y.BorderContainer::
Frame,y.RowContainer::Frame,x.arguments.NumColumns,x.state.widths.value,x._minWidths,x.arguments.FixedWidth,x.arguments.
ProportionalWidth if not x.arguments.Resizable then if E then if F then for G=1,B do C[G]=D[G]end else local G=0 for H,I
in D do G=math.max(G,I)end for H=1,B do C[H]=G end end else if F then local G=0 for H,I in D do G+=I end local H=1/G for
I=1,B do C[I]=H*D[I]end else local G=1/B for H=1,B do C[H]=G end end end end local G=UDim.new()for H=1,B do local I=C[H]
local J=UDim.new(if E then 0 else math.clamp(I,0,1),if E then math.max(I,0)else 0)x._widths[H]=J G+=J for K,L in x.
_cellInstances do L[H].Size=UDim2.new(J,UDim.new())end x._cellInstances[-1][H].Size=UDim2.new(J+UDim.new(0,(if H>1 then-
2 else 0)-3),UDim.new())end local H=G.Offset if not x.arguments.FixedWidth or not x.arguments.LimitTableWidth then H=
math.huge end z.UISizeConstraint.MaxSize=Vector2.new(H,math.huge)A.UISizeConstraint.MaxSize=Vector2.new(H,math.huge)x.
_columnBorders[0].Position=UDim2.fromOffset(H-3,0)end,ChildAdded=function(x:f.Table,y:f.Widget)local z,A=x._rowIndex,x.
_columnIndex local B=x._rowInstances[z]x._rowCycles[z]=g._cycleTick j[x][A]=true if B~=nil then return x._cellInstances[
z][A]end B=v(x,z)if z==0 then B.Visible=x.arguments.Header end B.Parent=x._rowContainer if z>0 then local C=w(x,z-1,if z
==1 then'Strong'else'Light')C.Visible=x.arguments.InnerBorders and(if z==1 then(x.arguments.Header and x.arguments.
InnerBorders)and(x._rowInstances[0]~=nil)else true)x._rowBorders[z-1]=C C.Parent=x._rowContainer end return x.
_cellInstances[z][A]end,ChildDiscarded=function(x:f.Table,y:f.Widget)local z=y.Instance.Parent if z~=nil then local A=
tonumber(z.Name:sub(6))if A then j[x][A]=true end end end,Discard=function(x:f.Table)i[x.ID]=nil j[x]=nil x.Instance:
Destroy()h.discardState(x)end}::f.WidgetClass)end end)()end,function()local b,c,d=a(22)local e return(function(...)local
f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)g.WidgetConstructor('Text',{hasState=false,
hasChildren=false,Args={Text=1,Wrapped=2,Color=3,RichText=4},Events={hovered=h.EVENTS.hover(function(i:f.Widget)return i
.Instance end)},Generate=function(i:f.Text)local j=Instance.new'TextLabel'j.Name='Iris_Text'j.AutomaticSize=Enum.
AutomaticSize.XY j.Size=UDim2.fromOffset(0,0)j.BackgroundTransparency=1 j.BorderSizePixel=0 h.applyTextStyle(j)h.
UIPadding(j,Vector2.new(0,2))return j end,Update=function(i:f.Text)local j=i.Instance::TextLabel if i.arguments.Text==
nil then error('Text argument is required for Iris.Text().',5)end if i.arguments.Wrapped~=nil then j.TextWrapped=i.
arguments.Wrapped else j.TextWrapped=g._config.TextWrapped end if i.arguments.Color then j.TextColor3=i.arguments.Color
else j.TextColor3=g._config.TextColor end if i.arguments.RichText~=nil then j.RichText=i.arguments.RichText else j.
RichText=g._config.RichText end j.Text=i.arguments.Text end,Discard=function(i:f.Text)i.Instance:Destroy()end}::f.
WidgetClass)g.WidgetConstructor('SeparatorText',{hasState=false,hasChildren=false,Args={Text=1},Events={hovered=h.EVENTS
.hover(function(i:f.Widget)return i.Instance end)},Generate=function(i:f.SeparatorText)local j=Instance.new'Frame'j.Name
='Iris_SeparatorText'j.AutomaticSize=Enum.AutomaticSize.Y j.Size=UDim2.new(g._config.ItemWidth,UDim.new())j.
BackgroundTransparency=1 j.BorderSizePixel=0 j.ClipsDescendants=true h.UIPadding(j,Vector2.new(0,g._config.
SeparatorTextPadding.Y))h.UIListLayout(j,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemSpacing.X))j.
UIListLayout.VerticalAlignment=Enum.VerticalAlignment.Center local k=Instance.new'TextLabel'k.Name='TextLabel'k.
AutomaticSize=Enum.AutomaticSize.XY k.BackgroundTransparency=1 k.BorderSizePixel=0 k.LayoutOrder=1 h.applyTextStyle(k)k.
Parent=j local l=Instance.new'Frame'l.Name='Left'l.AnchorPoint=Vector2.new(1,0.5)l.Size=UDim2.fromOffset(g._config.
SeparatorTextPadding.X-g._config.ItemSpacing.X,g._config.SeparatorTextBorderSize)l.BackgroundColor3=g._config.
SeparatorColor l.BackgroundTransparency=g._config.SeparatorTransparency l.BorderSizePixel=0 l.Parent=j local m=Instance.
new'Frame'm.Name='Right'm.AnchorPoint=Vector2.new(1,0.5)m.Size=UDim2.new(1,0,0,g._config.SeparatorTextBorderSize)m.
BackgroundColor3=g._config.SeparatorColor m.BackgroundTransparency=g._config.SeparatorTransparency m.BorderSizePixel=0 m
.LayoutOrder=2 m.Parent=j return j end,Update=function(i:f.SeparatorText)local j=i.Instance::Frame local k:TextLabel=j.
TextLabel if i.arguments.Text==nil then error('Text argument is required for Iris.SeparatorText().',5)end k.Text=i.
arguments.Text end,Discard=function(i:f.SeparatorText)i.Instance:Destroy()end}::f.WidgetClass)end end)()end,function()
local b,c,d=a(23)local e return(function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.
WidgetUtility)local i={hasState=true,hasChildren=true,Events={collapsed={Init=function(i:f.CollapsingHeader)end,Get=
function(i:f.CollapsingHeader)return i.lastCollapsedTick==g._cycleTick end},uncollapsed={Init=function(i:f.
CollapsingHeader)end,Get=function(i:f.CollapsingHeader)return i.lastUncollapsedTick==g._cycleTick end},hovered=h.EVENTS.
hover(function(i)return i.Instance end)},Discard=function(i:f.CollapsingHeader)i.Instance:Destroy()h.discardState(i)end,
ChildAdded=function(i:f.CollapsingHeader,j:f.Widget)local k=i.ChildContainer::Frame k.Visible=i.state.isUncollapsed.
value return k end,UpdateState=function(i:f.CollapsingHeader)local j,k,l=i.state.isUncollapsed.value,i.Instance::Frame,i
.ChildContainer::Frame local m=k.Header::Frame local n=m.Button::TextButton local o:ImageLabel=n.Arrow o.Image=(j and h.
ICONS.DOWN_POINTING_TRIANGLE or h.ICONS.RIGHT_POINTING_TRIANGLE)if j then i.lastUncollapsedTick=g._cycleTick+1 else i.
lastCollapsedTick=g._cycleTick+1 end l.Visible=j end,GenerateState=function(i:f.CollapsingHeader)if i.state.
isUncollapsed==nil then i.state.isUncollapsed=g._widgetState(i,'isUncollapsed',i.arguments.DefaultOpen or false)end end}
::f.WidgetClass g.WidgetConstructor('Tree',h.extend(i,{Args={Text=1,SpanAvailWidth=2,NoIndent=3,DefaultOpen=4},Generate=
function(j:f.Tree)local k=Instance.new'Frame'k.Name='Iris_Tree'k.AutomaticSize=Enum.AutomaticSize.Y k.Size=UDim2.new(g.
_config.ItemWidth,UDim.new(0,0))k.BackgroundTransparency=1 k.BorderSizePixel=0 h.UIListLayout(k,Enum.FillDirection.
Vertical,UDim.new(0,0))local l=Instance.new'Frame'l.Name='TreeContainer'l.AutomaticSize=Enum.AutomaticSize.Y l.Size=
UDim2.fromScale(1,0)l.BackgroundTransparency=1 l.BorderSizePixel=0 l.LayoutOrder=1 l.Visible=false h.UIListLayout(l,Enum
.FillDirection.Vertical,UDim.new(0,g._config.ItemSpacing.Y))h.UIPadding(l,Vector2.zero).PaddingTop=UDim.new(0,g._config.
ItemSpacing.Y)l.Parent=k local m=Instance.new'Frame'm.Name='Header'm.AutomaticSize=Enum.AutomaticSize.Y m.Size=UDim2.
fromScale(1,0)m.BackgroundTransparency=1 m.BorderSizePixel=0 m.Parent=k local n=Instance.new'TextButton'n.Name='Button'n
.BackgroundTransparency=1 n.BorderSizePixel=0 n.Text=''n.AutoButtonColor=false h.applyInteractionHighlights('Background'
,n,m,{Color=Color3.fromRGB(0,0,0),Transparency=1,HoveredColor=g._config.HeaderHoveredColor,HoveredTransparency=g._config
.HeaderHoveredTransparency,ActiveColor=g._config.HeaderActiveColor,ActiveTransparency=g._config.HeaderActiveTransparency
})h.UIPadding(n,Vector2.zero).PaddingLeft=UDim.new(0,g._config.FramePadding.X)h.UIListLayout(n,Enum.FillDirection.
Horizontal,UDim.new(0,g._config.FramePadding.X)).VerticalAlignment=Enum.VerticalAlignment.Center n.Parent=m local o=
Instance.new'ImageLabel'o.Name='Arrow'o.Size=UDim2.fromOffset(g._config.TextSize,math.floor(g._config.TextSize*0.7))o.
BackgroundTransparency=1 o.BorderSizePixel=0 o.ImageColor3=g._config.TextColor o.ImageTransparency=g._config.
TextTransparency o.ScaleType=Enum.ScaleType.Fit o.Parent=n local p=Instance.new'TextLabel'p.Name='TextLabel'p.
AutomaticSize=Enum.AutomaticSize.XY p.Size=UDim2.fromOffset(0,0)p.BackgroundTransparency=1 p.BorderSizePixel=0 h.
UIPadding(p,Vector2.zero).PaddingRight=UDim.new(0,21)h.applyTextStyle(p)p.Parent=n h.applyButtonClick(n,function()j.
state.isUncollapsed:set(not j.state.isUncollapsed.value)end)j.ChildContainer=l return k end,Update=function(j:f.Tree)
local k,l=j.Instance::Frame,j.ChildContainer::Frame local m=k.Header::Frame local n=m.Button::TextButton local o:
TextLabel,p:UIPadding=n.TextLabel,l.UIPadding o.Text=j.arguments.Text or'Tree'if j.arguments.SpanAvailWidth then n.
AutomaticSize=Enum.AutomaticSize.Y n.Size=UDim2.fromScale(1,0)else n.AutomaticSize=Enum.AutomaticSize.XY n.Size=UDim2.
fromScale(0,0)end if j.arguments.NoIndent then p.PaddingLeft=UDim.new(0,0)else p.PaddingLeft=UDim.new(0,g._config.
IndentSpacing)end end}))g.WidgetConstructor('CollapsingHeader',h.extend(i,{Args={Text=1,DefaultOpen=2},Generate=function
(j:f.CollapsingHeader)local k=Instance.new'Frame'k.Name='Iris_CollapsingHeader'k.AutomaticSize=Enum.AutomaticSize.Y k.
Size=UDim2.new(g._config.ItemWidth,UDim.new(0,0))k.BackgroundTransparency=1 k.BorderSizePixel=0 h.UIListLayout(k,Enum.
FillDirection.Vertical,UDim.new(0,0))local l=Instance.new'Frame'l.Name='CollapsingHeaderContainer'l.AutomaticSize=Enum.
AutomaticSize.Y l.Size=UDim2.fromScale(1,0)l.BackgroundTransparency=1 l.BorderSizePixel=0 l.LayoutOrder=1 l.Visible=
false h.UIListLayout(l,Enum.FillDirection.Vertical,UDim.new(0,g._config.ItemSpacing.Y))h.UIPadding(l,Vector2.zero).
PaddingTop=UDim.new(0,g._config.ItemSpacing.Y)l.Parent=k local m=Instance.new'Frame'm.Name='Header'm.AutomaticSize=Enum.
AutomaticSize.Y m.Size=UDim2.fromScale(1,0)m.BackgroundTransparency=1 m.BorderSizePixel=0 m.Parent=k local n=Instance.
new'TextButton'n.Name='Button'n.AutomaticSize=Enum.AutomaticSize.Y n.Size=UDim2.fromScale(1,0)n.BackgroundColor3=g.
_config.HeaderColor n.BackgroundTransparency=g._config.HeaderTransparency n.BorderSizePixel=0 n.Text=''n.AutoButtonColor
=false n.ClipsDescendants=true h.UIPadding(n,g._config.FramePadding)h.applyFrameStyle(n,true)h.UIListLayout(n,Enum.
FillDirection.Horizontal,UDim.new(0,2*g._config.FramePadding.X)).VerticalAlignment=Enum.VerticalAlignment.Center h.
applyInteractionHighlights('Background',n,n,{Color=g._config.HeaderColor,Transparency=g._config.HeaderTransparency,
HoveredColor=g._config.HeaderHoveredColor,HoveredTransparency=g._config.HeaderHoveredTransparency,ActiveColor=g._config.
HeaderActiveColor,ActiveTransparency=g._config.HeaderActiveTransparency})n.Parent=m local o=Instance.new'ImageLabel'o.
Name='Arrow'o.AutomaticSize=Enum.AutomaticSize.Y o.Size=UDim2.fromOffset(g._config.TextSize,math.ceil(g._config.TextSize
*0.8))o.BackgroundTransparency=1 o.BorderSizePixel=0 o.ImageColor3=g._config.TextColor o.ImageTransparency=g._config.
TextTransparency o.ScaleType=Enum.ScaleType.Fit o.Parent=n local p=Instance.new'TextLabel'p.Name='TextLabel'p.
AutomaticSize=Enum.AutomaticSize.XY p.Size=UDim2.fromOffset(0,0)p.BackgroundTransparency=1 p.BorderSizePixel=0 h.
UIPadding(p,Vector2.zero).PaddingRight=UDim.new(0,21)h.applyTextStyle(p)p.Parent=n h.applyButtonClick(n,function()j.
state.isUncollapsed:set(not j.state.isUncollapsed.value)end)j.ChildContainer=l return k end,Update=function(j:f.
CollapsingHeader)local k=j.Instance::Frame local l=k.Header::Frame local m=l.Button::TextButton local n:TextLabel=m.
TextLabel n.Text=j.arguments.Text or'Collapsing Header'end}))end end)()end,function()local b,c,d=a(24)local e return(
function(...)local f=d(c.Parent.Parent.Types)return function(g:f.Internal,h:f.WidgetUtility)local function i()if g.
_rootInstance==nil then return end local j=g._rootInstance:FindFirstChild'PopupScreenGui'local k:Frame,l=j.
TooltipContainer,h.getMouseLocation()local m=h.findBestWindowPosForPopup(l,k.AbsoluteSize,g._config.
DisplaySafeAreaPadding,j.AbsoluteSize)k.Position=UDim2.fromOffset(m.X,m.Y)end h.registerEvent('InputChanged',function()
if not g._started then return end i()end)g.WidgetConstructor('Tooltip',{hasState=false,hasChildren=false,Args={Text=1},
Events={},Generate=function(j:f.Tooltip)j.parentWidget=g._rootWidget local k=Instance.new'Frame'k.Name='Iris_Tooltip'k.
AutomaticSize=Enum.AutomaticSize.Y k.Size=UDim2.new(g._config.ContentWidth,UDim.new(0,0))k.BorderSizePixel=0 k.
BackgroundTransparency=1 local l=Instance.new'TextLabel'l.Name='TooltipText'l.AutomaticSize=Enum.AutomaticSize.XY l.Size
=UDim2.fromOffset(0,0)l.BackgroundColor3=g._config.PopupBgColor l.BackgroundTransparency=g._config.PopupBgTransparency h
.applyTextStyle(l)h.UIStroke(l,g._config.PopupBorderSize,g._config.BorderActiveColor,g._config.BorderActiveTransparency)
h.UIPadding(l,g._config.WindowPadding)if g._config.PopupRounding>0 then h.UICorner(l,g._config.PopupRounding)end l.
Parent=k return k end,Update=function(j:f.Tooltip)local k=j.Instance::Frame local l:TextLabel=k.TooltipText if j.
arguments.Text==nil then error('Text argument is required for Iris.Tooltip().',5)end l.Text=j.arguments.Text i()end,
Discard=function(j:f.Tooltip)j.Instance:Destroy()end}::f.WidgetClass)local j,k,l,m,n,o,p,q,r:{[f.ID]:f.Window},s:f.
Window?,t:Vector2,u:f.Window?,v:Vector2,w:f.Window?=0,false,false,false,false,Enum.TopBottom.Top,Enum.LeftRight.Left,
false,{}local function x()if g._config.UseScreenGUIs==false then return end local y,z:f.Window=0xffff for A,B in r do if
B.state.isOpened.value and not B.arguments.NoNav then if B.Instance:IsA'ScreenGui'then local C=B.Instance.DisplayOrder
if C<y then y=C z=B end end end end if not z then return end if z.state.isUncollapsed.value==false then z.state.
isUncollapsed:set(true)end g.SetFocusedWindow(z)end local function y(z:f.Window,A:Vector2)local B,C,D,E=Vector2.new(z.
state.position.value.X,z.state.position.value.Y),(g._config.TextSize+2*g._config.FramePadding.Y)*2,h.
getScreenSizeForWindow(z),Vector2.new(g._config.WindowBorderSize+g._config.DisplaySafeAreaPadding.X,g._config.
WindowBorderSize+g._config.DisplaySafeAreaPadding.Y)local F=(D-B-E)return Vector2.new(math.clamp(A.X,C,math.max(F.X,C)),
math.clamp(A.Y,C,math.max(F.Y,C)))end local function z(A:f.Window,B:Vector2)local C,D,E=A.Instance,h.
getScreenSizeForWindow(A),Vector2.new(g._config.WindowBorderSize+g._config.DisplaySafeAreaPadding.X,g._config.
WindowBorderSize+g._config.DisplaySafeAreaPadding.Y)return Vector2.new(math.clamp(B.X,E.X,math.max(E.X,D.X-C.
WindowButton.AbsoluteSize.X-E.X)),math.clamp(B.Y,E.Y,math.max(E.Y,D.Y-C.WindowButton.AbsoluteSize.Y-E.Y)))end g.
SetFocusedWindow=function(A:f.Window?)if w==A then return end if q and w~=nil then if r[w.ID]then local B=w.Instance::
Frame local C=B.WindowButton::TextButton local D=C.Content::Frame local E:Frame=D.TitleBar if w.state.isUncollapsed.
value then E.BackgroundColor3=g._config.TitleBgColor E.BackgroundTransparency=g._config.TitleBgTransparency else E.
BackgroundColor3=g._config.TitleBgCollapsedColor E.BackgroundTransparency=g._config.TitleBgCollapsedTransparency end C.
UIStroke.Color=g._config.BorderColor end q=false w=nil end if A~=nil then q=true w=A local B=A.Instance::Frame local C=B
.WindowButton::TextButton local D=C.Content::Frame local E:Frame=D.TitleBar E.BackgroundColor3=g._config.
TitleBgActiveColor E.BackgroundTransparency=g._config.TitleBgActiveTransparency C.UIStroke.Color=g._config.
BorderActiveColor j+=1 if A.usesScreenGuis then B.DisplayOrder=j+g._config.DisplayOrderOffset else B.ZIndex=j+g._config.
DisplayOrderOffset end if A.state.isUncollapsed.value==false then A.state.isUncollapsed:set(true)end local F:GuiObject?=
h.GuiService.SelectedObject if F then if E.Visible then h.GuiService:Select(E)else h.GuiService:Select(A.ChildContainer)
end end end end h.registerEvent('InputBegan',function(A:InputObject)if not g._started then return end if A.UserInputType
==Enum.UserInputType.MouseButton1 then local B,C=false,h.getMouseLocation()for D,E in r do local F=E.Instance if not F
then continue end local G=F.WindowButton::TextButton local H:TextButton=G.ResizeBorder if H and h.isPosInsideRect(C,H.
AbsolutePosition-h.GuiOffset,H.AbsolutePosition-h.GuiOffset+H.AbsoluteSize)then B=true break end end if not B then g.
SetFocusedWindow(nil)end end if A.KeyCode==Enum.KeyCode.Tab and(h.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)or
h.UserInputService:IsKeyDown(Enum.KeyCode.RightControl))then x()end if A.UserInputType==Enum.UserInputType.MouseButton1
and m and not n and q and w then local B=w.state.position.value+(w.state.size.value/2)local C=h.getMouseLocation()-B if
math.abs(C.X)*w.state.size.value.Y>=math.abs(C.Y)*w.state.size.value.X then o=Enum.TopBottom.Center p=if math.sign(C.X)
==-1 then Enum.LeftRight.Left else Enum.LeftRight.Right else p=Enum.LeftRight.Center o=if math.sign(C.Y)==-1 then Enum.
TopBottom.Top else Enum.TopBottom.Bottom end l=true u=w end end)h.registerEvent('TouchTapInWorld',function(A,B:boolean)
if not g._started then return end if not B then g.SetFocusedWindow(nil)end end)h.registerEvent('InputChanged',function(A
:InputObject)if not g._started then return end if k and s then local B if A.UserInputType==Enum.UserInputType.Touch then
local C=A.Position B=Vector2.new(C.X,C.Y)else B=h.getMouseLocation()end local C=s.Instance::Frame local D:TextButton,E=C
.WindowButton,B-t local F=z(s,E)D.Position=UDim2.fromOffset(F.X,F.Y)s.state.position.value=F end if l and u and u.
arguments.NoResize~=true then local B=u.Instance::Frame local C:TextButton=B.WindowButton local D,E,F=Vector2.new(C.
Position.X.Offset,C.Position.Y.Offset),(Vector2.new(C.Size.X.Offset,C.Size.Y.Offset))if A.UserInputType==Enum.
UserInputType.Touch then F=A.Delta else F=h.getMouseLocation()-v end local G,H=D+Vector2.new(if p==Enum.LeftRight.Left
then F.X else 0,if o==Enum.TopBottom.Top then F.Y else 0),E+Vector2.new(if p==Enum.LeftRight.Left then-F.X elseif p==
Enum.LeftRight.Right then F.X else 0,if o==Enum.TopBottom.Top then-F.Y elseif o==Enum.TopBottom.Bottom then F.Y else 0)
local I,J=y(u,H),z(u,G)C.Size=UDim2.fromOffset(I.X,I.Y)u.state.size.value=I C.Position=UDim2.fromOffset(J.X,J.Y)u.state.
position.value=J end v=h.getMouseLocation()end)h.registerEvent('InputEnded',function(A,B)if not g._started then return
end if(A.UserInputType==Enum.UserInputType.MouseButton1 or A.UserInputType==Enum.UserInputType.Touch)and k and s then
local C=s.Instance::Frame local D:TextButton=C.WindowButton k=false s.state.position:set(Vector2.new(D.Position.X.Offset
,D.Position.Y.Offset))end if(A.UserInputType==Enum.UserInputType.MouseButton1 or A.UserInputType==Enum.UserInputType.
Touch)and l and u then local C=u.Instance::Instance l=false u.state.size:set(C.WindowButton.AbsoluteSize)end if A.
KeyCode==Enum.KeyCode.ButtonX then x()end end)g.WidgetConstructor('Window',{hasState=true,hasChildren=true,Args={Title=1
,NoTitleBar=2,NoBackground=3,NoCollapse=4,NoClose=5,NoMove=6,NoScrollbar=7,NoResize=8,NoNav=9,NoMenu=10},Events={closed=
{Init=function(A:f.Window)end,Get=function(A:f.Window)return A.lastClosedTick==g._cycleTick end},opened={Init=function(A
:f.Window)end,Get=function(A:f.Window)return A.lastOpenedTick==g._cycleTick end},collapsed={Init=function(A:f.Window)end
,Get=function(A:f.Window)return A.lastCollapsedTick==g._cycleTick end},uncollapsed={Init=function(A:f.Window)end,Get=
function(A:f.Window)return A.lastUncollapsedTick==g._cycleTick end},hovered=h.EVENTS.hover(function(A:f.Widget)local B=A
.Instance::Frame return B.WindowButton end)},Generate=function(A:f.Window)A.parentWidget=g._rootWidget A.usesScreenGuis=
g._config.UseScreenGUIs r[A.ID]=A local B if A.usesScreenGuis then B=Instance.new'ScreenGui'B.ResetOnSpawn=false B.
ZIndexBehavior=Enum.ZIndexBehavior.Sibling B.DisplayOrder=g._config.DisplayOrderOffset B.ScreenInsets=g._config.
ScreenInsets B.IgnoreGuiInset=g._config.IgnoreGuiInset else B=Instance.new'Frame'B.AnchorPoint=Vector2.new(0.5,0.5)B.
Position=UDim2.fromScale(0.5,0.5)B.Size=UDim2.fromScale(1,1)B.BackgroundTransparency=1 B.ZIndex=g._config.
DisplayOrderOffset end B.Name='Iris_Window'local C=Instance.new'TextButton'C.Name='WindowButton'C.Size=UDim2.fromOffset(
0,0)C.BackgroundTransparency=1 C.BorderSizePixel=0 C.Text=''C.AutoButtonColor=false C.ClipsDescendants=false C.
Selectable=false C.SelectionImageObject=g.SelectionImageObject C.SelectionGroup=true C.SelectionBehaviorUp=Enum.
SelectionBehavior.Stop C.SelectionBehaviorDown=Enum.SelectionBehavior.Stop C.SelectionBehaviorLeft=Enum.
SelectionBehavior.Stop C.SelectionBehaviorRight=Enum.SelectionBehavior.Stop h.UIStroke(C,g._config.WindowBorderSize,g.
_config.BorderColor,g._config.BorderTransparency)C.Parent=B h.applyInputBegan(C,function(D)if D.UserInputType==Enum.
UserInputType.MouseMovement or D.UserInputType==Enum.UserInputType.Keyboard then return end if A.state.isUncollapsed.
value then g.SetFocusedWindow(A)end if not A.arguments.NoMove and D.UserInputType==Enum.UserInputType.MouseButton1 then
s=A k=true t=h.getMouseLocation()-A.state.position.value end end)local D=Instance.new'Frame'D.Name='Content'D.
AnchorPoint=Vector2.new(0.5,0.5)D.Position=UDim2.fromScale(0.5,0.5)D.Size=UDim2.fromScale(1,1)D.BackgroundTransparency=1
D.ClipsDescendants=true D.Parent=C local E=h.UIListLayout(D,Enum.FillDirection.Vertical,UDim.new(0,0))E.
HorizontalAlignment=Enum.HorizontalAlignment.Center E.VerticalAlignment=Enum.VerticalAlignment.Top local F=Instance.new
'ScrollingFrame'F.Name='WindowContainer'F.Size=UDim2.fromScale(1,1)F.BackgroundColor3=g._config.WindowBgColor F.
BackgroundTransparency=g._config.WindowBgTransparency F.BorderSizePixel=0 F.AutomaticCanvasSize=Enum.AutomaticSize.Y F.
ScrollBarImageTransparency=g._config.ScrollbarGrabTransparency F.ScrollBarImageColor3=g._config.ScrollbarGrabColor F.
CanvasSize=UDim2.fromScale(0,0)F.VerticalScrollBarInset=Enum.ScrollBarInset.ScrollBar F.TopImage=h.ICONS.BLANK_SQUARE F.
MidImage=h.ICONS.BLANK_SQUARE F.BottomImage=h.ICONS.BLANK_SQUARE F.LayoutOrder=A.ZIndex+0xffff F.ClipsDescendants=true h
.UIPadding(F,g._config.WindowPadding)F.Parent=D local G=Instance.new'UIFlexItem'G.FlexMode=Enum.UIFlexMode.Fill G.
ItemLineAlignment=Enum.ItemLineAlignment.End G.Parent=F F:GetPropertyChangedSignal'CanvasPosition':Connect(function()A.
state.scrollDistance.value=F.CanvasPosition.Y end)h.applyInputBegan(F,function(H)if H.UserInputType==Enum.UserInputType.
MouseMovement or H.UserInputType==Enum.UserInputType.Keyboard then return end if A.state.isUncollapsed.value then g.
SetFocusedWindow(A)end end)local H=Instance.new'Frame'H.Name='TerminatingFrame'H.Size=UDim2.fromOffset(0,g._config.
WindowPadding.Y+g._config.FramePadding.Y)H.BackgroundTransparency=1 H.BorderSizePixel=0 H.LayoutOrder=0x7ffffff0 h.
UIListLayout(F,Enum.FillDirection.Vertical,UDim.new(0,g._config.ItemSpacing.Y)).VerticalAlignment=Enum.VerticalAlignment
.Top H.Parent=F local I=Instance.new'Frame'I.Name='TitleBar'I.AutomaticSize=Enum.AutomaticSize.Y I.Size=UDim2.fromScale(
1,0)I.BorderSizePixel=0 I.ClipsDescendants=true I.Parent=D h.UIPadding(I,Vector2.new(g._config.FramePadding.X))h.
UIListLayout(I,Enum.FillDirection.Horizontal,UDim.new(0,g._config.ItemInnerSpacing.X)).VerticalAlignment=Enum.
VerticalAlignment.Center h.applyInputBegan(I,function(J)if J.UserInputType==Enum.UserInputType.Touch then if not A.
arguments.NoMove then s=A k=true local K=J.Position t=Vector2.new(K.X,K.Y)-A.state.position.value end end end)local J,K=
g._config.TextSize+((g._config.FramePadding.Y-1)*2),Instance.new'TextButton'K.Name='CollapseButton'K.AutomaticSize=Enum.
AutomaticSize.None K.AnchorPoint=Vector2.new(0,0.5)K.Size=UDim2.fromOffset(J,J)K.Position=UDim2.fromScale(0,0.5)K.
BackgroundTransparency=1 K.BorderSizePixel=0 K.AutoButtonColor=false K.Text=''h.UICorner(K)K.Parent=I h.
applyButtonClick(K,function()A.state.isUncollapsed:set(not A.state.isUncollapsed.value)end)h.applyInteractionHighlights(
'Background',K,K,{Color=g._config.ButtonColor,Transparency=1,HoveredColor=g._config.ButtonHoveredColor,
HoveredTransparency=g._config.ButtonHoveredTransparency,ActiveColor=g._config.ButtonActiveColor,ActiveTransparency=g.
_config.ButtonActiveTransparency})local L=Instance.new'ImageLabel'L.Name='Arrow'L.AnchorPoint=Vector2.new(0.5,0.5)L.Size
=UDim2.fromOffset(math.floor(0.7*J),math.floor(0.7*J))L.Position=UDim2.fromScale(0.5,0.5)L.BackgroundTransparency=1 L.
BorderSizePixel=0 L.Image=h.ICONS.MULTIPLICATION_SIGN L.ImageColor3=g._config.TextColor L.ImageTransparency=g._config.
TextTransparency L.Parent=K local M=Instance.new'TextButton'M.Name='CloseButton'M.AutomaticSize=Enum.AutomaticSize.None
M.AnchorPoint=Vector2.new(1,0.5)M.Size=UDim2.fromOffset(J,J)M.Position=UDim2.fromScale(1,0.5)M.BackgroundTransparency=1
M.BorderSizePixel=0 M.Text=''M.AutoButtonColor=false M.LayoutOrder=2 h.UICorner(M)h.applyButtonClick(M,function()A.state
.isOpened:set(false)end)h.applyInteractionHighlights('Background',M,M,{Color=g._config.ButtonColor,Transparency=1,
HoveredColor=g._config.ButtonHoveredColor,HoveredTransparency=g._config.ButtonHoveredTransparency,ActiveColor=g._config.
ButtonActiveColor,ActiveTransparency=g._config.ButtonActiveTransparency})M.Parent=I local N=Instance.new'ImageLabel'N.
Name='Icon'N.AnchorPoint=Vector2.new(0.5,0.5)N.Size=UDim2.fromOffset(math.floor(0.7*J),math.floor(0.7*J))N.Position=
UDim2.fromScale(0.5,0.5)N.BackgroundTransparency=1 N.BorderSizePixel=0 N.Image=h.ICONS.MULTIPLICATION_SIGN N.ImageColor3
=g._config.TextColor N.ImageTransparency=g._config.TextTransparency N.Parent=M local O=Instance.new'TextLabel'O.Name=
'Title'O.AutomaticSize=Enum.AutomaticSize.XY O.BorderSizePixel=0 O.BackgroundTransparency=1 O.LayoutOrder=1 O.
ClipsDescendants=true h.UIPadding(O,Vector2.new(0,g._config.FramePadding.Y))h.applyTextStyle(O)O.TextXAlignment=Enum.
TextXAlignment[g._config.WindowTitleAlign.Name]::Enum.TextXAlignment local Q=Instance.new'UIFlexItem'Q.FlexMode=Enum.
UIFlexMode.Fill Q.ItemLineAlignment=Enum.ItemLineAlignment.Center Q.Parent=O O.Parent=I local R,S=g._config.TextSize+g.
_config.FramePadding.X,Instance.new'ImageButton'S.Name='LeftResizeGrip'S.AnchorPoint=Vector2.yAxis S.Rotation=180 S.
Position=UDim2.fromScale(0,1)S.Size=UDim2.fromOffset(R,R)S.BackgroundTransparency=1 S.BorderSizePixel=0 S.Image=h.ICONS.
BOTTOM_RIGHT_CORNER S.ImageColor3=g._config.ResizeGripColor S.ImageTransparency=1 S.AutoButtonColor=false S.ZIndex=3 S.
Parent=C h.applyInteractionHighlights('Image',S,S,{Color=g._config.ResizeGripColor,Transparency=1,HoveredColor=g._config
.ResizeGripHoveredColor,HoveredTransparency=g._config.ResizeGripHoveredTransparency,ActiveColor=g._config.
ResizeGripActiveColor,ActiveTransparency=g._config.ResizeGripActiveTransparency})h.applyButtonDown(S,function()if not q
or not(w==A)then g.SetFocusedWindow(A)end l=true o=Enum.TopBottom.Bottom p=Enum.LeftRight.Left u=A end)local T=Instance.
new'ImageButton'T.Name='RightResizeGrip'T.AnchorPoint=Vector2.one T.Rotation=90 T.Position=UDim2.fromScale(1,1)T.Size=
UDim2.fromOffset(R,R)T.BackgroundTransparency=1 T.BorderSizePixel=0 T.Image=h.ICONS.BOTTOM_RIGHT_CORNER T.ImageColor3=g.
_config.ResizeGripColor T.ImageTransparency=g._config.ResizeGripTransparency T.AutoButtonColor=false T.ZIndex=3 T.Parent
=C h.applyInteractionHighlights('Image',T,T,{Color=g._config.ResizeGripColor,Transparency=g._config.
ResizeGripTransparency,HoveredColor=g._config.ResizeGripHoveredColor,HoveredTransparency=g._config.
ResizeGripHoveredTransparency,ActiveColor=g._config.ResizeGripActiveColor,ActiveTransparency=g._config.
ResizeGripActiveTransparency})h.applyButtonDown(T,function()if not q or not(w==A)then g.SetFocusedWindow(A)end l=true o=
Enum.TopBottom.Bottom p=Enum.LeftRight.Right u=A end)local U=Instance.new'ImageButton'U.Name='LeftResizeBorder'U.
AnchorPoint=Vector2.new(1,0.5)U.Position=UDim2.fromScale(0,0.5)U.Size=UDim2.new(0,g._config.WindowResizePadding.X,1,2*g.
_config.WindowBorderSize)U.Transparency=1 U.Image=h.ICONS.BORDER U.ResampleMode=Enum.ResamplerMode.Pixelated U.ScaleType
=Enum.ScaleType.Slice U.SliceCenter=Rect.new(0,0,1,1)U.ImageRectOffset=Vector2.new(2,2)U.ImageRectSize=Vector2.new(2,1)U
.ImageTransparency=1 U.AutoButtonColor=false U.ZIndex=4 U.Parent=C local V=Instance.new'ImageButton'V.Name=
'RightResizeBorder'V.AnchorPoint=Vector2.new(0,0.5)V.Position=UDim2.fromScale(1,0.5)V.Size=UDim2.new(0,g._config.
WindowResizePadding.X,1,2*g._config.WindowBorderSize)V.Transparency=1 V.Image=h.ICONS.BORDER V.ResampleMode=Enum.
ResamplerMode.Pixelated V.ScaleType=Enum.ScaleType.Slice V.SliceCenter=Rect.new(1,0,2,1)V.ImageRectOffset=Vector2.new(1,
2)V.ImageRectSize=Vector2.new(2,1)V.ImageTransparency=1 V.AutoButtonColor=false V.ZIndex=4 V.Parent=C local W=Instance.
new'ImageButton'W.Name='TopResizeBorder'W.AnchorPoint=Vector2.new(0.5,1)W.Position=UDim2.fromScale(0.5,0)W.Size=UDim2.
new(1,2*g._config.WindowBorderSize,0,g._config.WindowResizePadding.Y)W.Transparency=1 W.Image=h.ICONS.BORDER W.
ResampleMode=Enum.ResamplerMode.Pixelated W.ScaleType=Enum.ScaleType.Slice W.SliceCenter=Rect.new(0,0,1,1)W.
ImageRectOffset=Vector2.new(2,2)W.ImageRectSize=Vector2.new(1,2)W.ImageTransparency=1 W.AutoButtonColor=false W.ZIndex=4
W.Parent=C local X=Instance.new'ImageButton'X.Name='BottomResizeBorder'X.AnchorPoint=Vector2.new(0.5,0)X.Position=UDim2.
fromScale(0.5,1)X.Size=UDim2.new(1,2*g._config.WindowBorderSize,0,g._config.WindowResizePadding.Y)X.Transparency=1 X.
Image=h.ICONS.BORDER X.ResampleMode=Enum.ResamplerMode.Pixelated X.ScaleType=Enum.ScaleType.Slice X.SliceCenter=Rect.
new(0,1,1,2)X.ImageRectOffset=Vector2.new(2,1)X.ImageRectSize=Vector2.new(1,2)X.ImageTransparency=1 X.AutoButtonColor=
false X.ZIndex=4 X.Parent=C h.applyInteractionHighlights('Image',U,U,{Color=g._config.ResizeGripColor,Transparency=1,
HoveredColor=g._config.ResizeGripHoveredColor,HoveredTransparency=g._config.ResizeGripHoveredTransparency,ActiveColor=g.
_config.ResizeGripActiveColor,ActiveTransparency=g._config.ResizeGripActiveTransparency})h.applyInteractionHighlights(
'Image',V,V,{Color=g._config.ResizeGripColor,Transparency=1,HoveredColor=g._config.ResizeGripHoveredColor,
HoveredTransparency=g._config.ResizeGripHoveredTransparency,ActiveColor=g._config.ResizeGripActiveColor,
ActiveTransparency=g._config.ResizeGripActiveTransparency})h.applyInteractionHighlights('Image',W,W,{Color=g._config.
ResizeGripColor,Transparency=1,HoveredColor=g._config.ResizeGripHoveredColor,HoveredTransparency=g._config.
ResizeGripHoveredTransparency,ActiveColor=g._config.ResizeGripActiveColor,ActiveTransparency=g._config.
ResizeGripActiveTransparency})h.applyInteractionHighlights('Image',X,X,{Color=g._config.ResizeGripColor,Transparency=1,
HoveredColor=g._config.ResizeGripHoveredColor,HoveredTransparency=g._config.ResizeGripHoveredTransparency,ActiveColor=g.
_config.ResizeGripActiveColor,ActiveTransparency=g._config.ResizeGripActiveTransparency})local Y=Instance.new'Frame'Y.
Name='ResizeBorder'Y.Position=UDim2.fromOffset(-g._config.WindowResizePadding.X,-g._config.WindowResizePadding.Y)Y.Size=
UDim2.new(1,g._config.WindowResizePadding.X*2,1,g._config.WindowResizePadding.Y*2)Y.BackgroundTransparency=1 Y.
BorderSizePixel=0 Y.Active=false Y.Selectable=false Y.ClipsDescendants=false Y.Parent=C h.applyMouseEnter(Y,function()if
w==A then m=true end end)h.applyMouseLeave(Y,function()if w==A then m=false end end)h.applyInputBegan(Y,function(Z)if Z.
UserInputType==Enum.UserInputType.MouseMovement or Z.UserInputType==Enum.UserInputType.Keyboard then return end if A.
state.isUncollapsed.value then g.SetFocusedWindow(A)end end)h.applyMouseEnter(C,function()if w==A then n=true end end)h.
applyMouseLeave(C,function()if w==A then n=false end end)A.ChildContainer=F return B end,GenerateState=function(A:f.
Window)if A.state.size==nil then A.state.size=g._widgetState(A,'size',Vector2.new(400,300))end if A.state.position==nil
then A.state.position=g._widgetState(A,'position',if q and w then w.state.position.value+Vector2.new(15,45)else Vector2.
new(150,250))end A.state.position.value=z(A,A.state.position.value)A.state.size.value=y(A,A.state.size.value)if A.state.
isUncollapsed==nil then A.state.isUncollapsed=g._widgetState(A,'isUncollapsed',true)end if A.state.isOpened==nil then A.
state.isOpened=g._widgetState(A,'isOpened',true)end if A.state.scrollDistance==nil then A.state.scrollDistance=g.
_widgetState(A,'scrollDistance',0)end end,Update=function(A:f.Window)local B,C=A.Instance::GuiObject,A.ChildContainer::
ScrollingFrame local D=B.WindowButton::TextButton local E=D.Content::Frame local F=E.TitleBar::Frame local G:TextLabel,H
:Frame?,I:TextButton,J:TextButton,K:Frame,L:Frame,M:Frame,N:Frame=F.Title,E:FindFirstChild'Iris_MenuBar',D.
LeftResizeGrip,D.RightResizeGrip,D.LeftResizeBorder,D.RightResizeBorder,D.TopResizeBorder,D.BottomResizeBorder if A.
arguments.NoResize~=true then I.Visible=true J.Visible=true K.Visible=true L.Visible=true M.Visible=true N.Visible=true
else I.Visible=false J.Visible=false K.Visible=false L.Visible=false M.Visible=false N.Visible=false end if A.arguments.
NoScrollbar then C.ScrollBarThickness=0 else C.ScrollBarThickness=g._config.ScrollbarSize end if A.arguments.NoTitleBar
then F.Visible=false else F.Visible=true end if H then if A.arguments.NoMenu then H.Visible=false else H.Visible=true
end end if A.arguments.NoBackground then C.BackgroundTransparency=1 else C.BackgroundTransparency=g._config.
WindowBgTransparency end if A.arguments.NoCollapse then F.CollapseButton.Visible=false else F.CollapseButton.Visible=
true end if A.arguments.NoClose then F.CloseButton.Visible=false else F.CloseButton.Visible=true end G.Text=A.arguments.
Title or''end,UpdateState=function(A:f.Window)local B,C,D,E,F,G,H=A.state.size.value,A.state.position.value,A.state.
isUncollapsed.value,A.state.isOpened.value,A.state.scrollDistance.value,A.Instance::Frame,A.ChildContainer::
ScrollingFrame local I=G.WindowButton::TextButton local J=I.Content::Frame local K,L:Frame?,M:TextButton,N:TextButton,O:
Frame,Q:Frame,R:Frame,S:Frame=J.TitleBar::Frame,J:FindFirstChild'Iris_MenuBar',I.LeftResizeGrip,I.RightResizeGrip,I.
LeftResizeBorder,I.RightResizeBorder,I.TopResizeBorder,I.BottomResizeBorder I.Size=UDim2.fromOffset(B.X,B.Y)I.Position=
UDim2.fromOffset(C.X,C.Y)if E then if A.usesScreenGuis then G.Enabled=true I.Visible=true else G.Visible=true I.Visible=
true end A.lastOpenedTick=g._cycleTick+1 else if A.usesScreenGuis then G.Enabled=false I.Visible=false else G.Visible=
false I.Visible=false end A.lastClosedTick=g._cycleTick+1 end if D then K.CollapseButton.Arrow.Image=h.ICONS.
DOWN_POINTING_TRIANGLE if L then L.Visible=not A.arguments.NoMenu end H.Visible=true if A.arguments.NoResize~=true then
M.Visible=true N.Visible=true O.Visible=true Q.Visible=true R.Visible=true S.Visible=true end I.AutomaticSize=Enum.
AutomaticSize.None A.lastUncollapsedTick=g._cycleTick+1 else local T:number=K.AbsoluteSize.Y K.CollapseButton.Arrow.
Image=h.ICONS.RIGHT_POINTING_TRIANGLE if L then L.Visible=false end H.Visible=false M.Visible=false N.Visible=false O.
Visible=false Q.Visible=false R.Visible=false S.Visible=false I.Size=UDim2.fromOffset(B.X,T)A.lastCollapsedTick=g.
_cycleTick+1 end if E and D then g.SetFocusedWindow(A)else K.BackgroundColor3=g._config.TitleBgCollapsedColor K.
BackgroundTransparency=g._config.TitleBgCollapsedTransparency I.UIStroke.Color=g._config.BorderColor g.SetFocusedWindow(
nil)end if F and F~=0 then local T,U=#g._postCycleCallbacks+1,g._cycleTick+1 g._postCycleCallbacks[T]=function()if g.
_cycleTick>=U then if A.lastCycleTick~=-1 then H.CanvasPosition=Vector2.new(0,F)end g._postCycleCallbacks[T]=nil end end
end end,ChildAdded=function(A:f.Window,B:f.Widget)local C=A.Instance::Frame local D=C.WindowButton::TextButton local E=D
.Content::Frame if B.type=='MenuBar'then local F=A.ChildContainer::ScrollingFrame B.Instance.ZIndex=F.ZIndex+1 B.
Instance.LayoutOrder=F.LayoutOrder-1 return E end return A.ChildContainer end,Discard=function(A:f.Window)if w==A then w
=nil q=false end if s==A then s=nil k=false end if u==A then u=nil l=false end r[A.ID]=nil A.Instance:Destroy()h.
discardState(A)end}::f.WidgetClass)end end)()end},{{1,2,{'Iris'},{{4,2,{'PubTypes'}},{3,2,{'Internal'}},{9,2,{'widgets'}
,{{18,2,{'RadioButton'}},{15,2,{'Input'}},{14,2,{'Image'}},{24,2,{'Window'}},{23,2,{'Tree'}},{17,2,{'Plot'}},{22,2,{
'Text'}},{16,2,{'Menu'}},{20,2,{'Tab'}},{21,2,{'Table'}},{11,2,{'Checkbox'}},{13,2,{'Format'}},{10,2,{'Button'}},{19,2,{
'Root'}},{12,2,{'Combo'}}}},{5,2,{'Types'}},{6,2,{'WidgetTypes'}},{8,2,{'demoWindow'}},{7,2,{'config'}},{2,2,{'API'}}}}}
,'0.4.2','WaxRuntime',string,task,setmetatable,error,next,table,unpack,coroutine,script,type,require,pcall,tostring,
tonumber,_VERSION local v,w,x,y,z,A,B=k.insert,k.remove,k.freeze or function(v)return v end,m.wrap,f.sub,f.match,f.
gmatch if t and z(t,1,4)=='Lune'then local C,D=q(p,'@lune/task')if C and D then g=D end end local C=g and g.defer local
D,E,F,G,H,I,J,K,L=C or function(D,...)y(D)(...)end,{[1]='Folder',[2]='ModuleScript',[3]='Script',[4]='LocalScript',[5]=
'StringValue'},{},{},{},{},{},{},{}local M,N={GetFullName={{},function(M)local N,O=M.Name,M.Parent while O do N=O.Name..
'.'..N O=O.Parent end return N end},GetChildren={{},function(M)local N={}for O in j,L[M]do v(N,O)end return N end},
GetDescendants={{},function(M)local N={}for O in j,L[M]do v(N,O)for Q,R in j,O:GetDescendants()do v(N,R)end end return N
end},FindFirstChild={{'string','boolean?'},function(M,N,O)local Q=L[M]for R in j,Q do if R.Name==N then return R end end
if O then for R in j,Q do return R:FindFirstChild(N,true)end end end},FindFirstAncestor={{'string'},function(M,N)local O
=M.Parent while O do if O.Name==N then return O end O=O.Parent end end},WaitForChild={{'string','number?'},function(M,N)
return M:FindFirstChild(N)end}},{}for O,Q in j,M do local R,S,T=Q[1],Q[2],{}for U,V in j,R do local W,X=A(V,
'^([^%?]+)(%??)')T[U]={W,X}end N[O]=function(U,...)if not L[U]then i("Expected ':' not '.' calling member function "..O,
2)end local V={...}for W,X in j,T do local Y=V[W]local Z,_,aa=o(Y),X[1],X[2]if Y==nil and not aa then i('Argument '..Y..
' missing or nil',3)end if _~='any'and Z~=_ and not(Z=='nil'and aa)then i('Argument '..W..' expects type "'.._..
'", got "'..Z..'"',2)end end return S(U,...)end end local function aa(O,Q,R)local S,T=(h({},{__mode='k'}))local function 
U(V)i(V..' is not a valid (virtual) member of '..O..' "'..Q..'"',3)end local function V(W)i(
'Unable to assign (virtual) property '..W..'. Property is read only',3)end local W,X={},{}X.__metatable=false X.__index=
function(Y,Z)if Z=='ClassName'then return O elseif Z=='Name'then return Q elseif Z=='Parent'then return R elseif O==
'StringValue'and Z=='Value'then return T else local _=N[Z]if _ then return _ end end for _ in j,S do if _.Name==Z then
return _ end end U(Z)end X.__newindex=function(Y,Z,_)if Z=='ClassName'then V(Z)elseif Z=='Name'then Q=_ elseif Z==
'Parent'then if _==W then return end if R~=nil then L[R][W]=nil end R=_ if _~=nil then L[_][W]=true end elseif O==
'StringValue'and Z=='Value'then T=_ else U(Z)end end X.__tostring=function()return Q end h(W,X)L[W]=S if R~=nil then L[R
][W]=true end return W end local function O(Q,R)local S,T,U,V=Q[1],Q[2],Q[3],Q[4]local W=E[T]local X=U and w(U,1)or W
local Y=aa(W,X,R)F[S]=Y if U then for Z,_ in j,U do Y[Z]=_ end end if V then for Z,_ in j,V do O(_,Y)end end return Y
end local Q=aa('Folder','['..e..']')for R,S in j,c do O(S,Q)end for R,S in j,b do local T=F[R]G[T]=S H[T]=R local U=T.
ClassName if U=='LocalScript'or U=='Script'then v(J,T)end end local function R(S)local T,U=S.ClassName,I[S]if U and T==
'ModuleScript'then return l(U)end local V=G[S]local function W(X)X=r(X)local Y,Z,_=S:GetFullName(),A(X,
'[^:]+:(%d+): (.+)')if not Z or not u then return Y..':*: '..(_ or X)end Z=s(Z)local ab=H[S]local ac=u[ab]local ad=Z-ac+
1 if ad<0 then ad='?'end return Y..':'..ad..': '.._ end if T=='LocalScript'or T=='Script'then local ab,ac=q(V)if not ab
then i(W(ac),0)end else local ab={q(V)}local ac=w(ab,1)if not ac then local ad=w(ab,1)i(W(ad),0)end I[S]=ab return l(ab)
end end function a(ab)local ac=F[ab]local function ad(S,...)local T={q(S,...)}local U=w(T,1)if not U then i(T[1],3)end
return l(T)end local S=x(h({},{__index=K,__newindex=function(S,T,U)K[T]=U end,__len=function()return#K end,__iter=
function()return j,K end}))local T,U=x{version=d,envname=e,shared=S,script=n,require=p},ac local function V(W,...)local
X,Y,Z=o(W),'Attempted to call require with a non-ModuleScript','Attempted to call require with self'if X=='table'and L[W
]then if W.ClassName~='ModuleScript'then i(Y,2)elseif W==ac then i(Z,2)end return R(W)elseif X=='string'and z(W,1,1)~=
'@'then if#W==0 then i('Attempted to call require with empty string',2)end local _=ac if z(W,1,1)=='/'then _=Q elseif z(
W,1,2)=='./'then W=z(W,3)end local ae for af in B(W,'([^/]*)/?')do local ag=af if af=='.'then ag=''elseif af=='..'then _
=_.Parent ag=''end if ag~=''then local ah=_:FindFirstChild(ag)if not ah then local ai=_.Parent if ai then ah=ai:
FindFirstChild(ag)end end if ah then _=ah elseif af~=ae and af~='init'and af~='init.server'and af~='init.client'then i(
'Virtual script path "'..W..'" not found',2)end end ae=af end if _.ClassName~='ModuleScript'then i(Y,2)elseif _==ac then
i(Z,2)end return R(_)end return ad(p,W,...)end return T,U,V end for ab,ac in j,J do D(R,ac)end return R(Q:GetChildren()[
1])