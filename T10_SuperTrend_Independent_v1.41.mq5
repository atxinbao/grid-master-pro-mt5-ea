
#property copyright ""
#property link      ""

#property version   "1.41"
#property description "T10独立测试版：SuperTrend多空信号参数独立"

//================ ATR句柄（新增） ================//
int atrHandle_顺势;
int atrHandle_逆势;

int macdHandle_自定义 = INVALID_HANDLE;
int superTrendHandle_方向 = INVALID_HANDLE;
int superTrendHandle_开仓 = INVALID_HANDLE;
int superTrendHandle_平仓 = INVALID_HANDLE;
int superTrendHandle_空头方向 = INVALID_HANDLE;
int superTrendHandle_空头开仓 = INVALID_HANDLE;
int superTrendHandle_空头平仓 = INVALID_HANDLE;

bool     自定义MACD句柄可用 = false;
datetime 上次自定义MACD重试时间 = 0;
datetime 上次MACD数据不足日志时间 = 0;

input string RSI参数="===== RSI参数说明=====";
input ENUM_TIMEFRAMES RSI时间周期 =0;
input  int  RSI周期=14;
input  int  高阈值=75;
input  int  低阈值=25;
input string 趋势方向参数="===== SuperTrend方向参数 =====";
input ENUM_TIMEFRAMES 趋势方向时间周期 = PERIOD_CURRENT;
input int 趋势方向ATR周期 = 10;
input double 趋势方向倍数 = 3.0;
input string 空头趋势方向参数="===== 空头SuperTrend方向参数 =====";
input ENUM_TIMEFRAMES 空头趋势方向时间周期 = PERIOD_D1;
input int 空头趋势方向ATR周期 = 10;
input double 空头趋势方向倍数 = 3.0;
input string 趋势平仓参数="===== SuperTrend平仓参数 =====";
input ENUM_TIMEFRAMES 趋势平仓时间周期 = PERIOD_CURRENT;
input int 趋势平仓ATR周期 = 10;
input double 趋势平仓倍数 = 3.0;
input string 空头趋势平仓参数="===== 空头SuperTrend平仓参数 =====";
input ENUM_TIMEFRAMES 空头趋势平仓时间周期 = PERIOD_H2;
input int 空头趋势平仓ATR周期 = 10;
input double 空头趋势平仓倍数 = 3.0;
input bool 趋势平仓开关 =false;
input int 均线之下多少点平多单 =500;
input int 均线之上多少点平空单 =500;
input int 逆势单大于几单启动 =10;
input string macd参数="===== macd参数说明=====";
input ENUM_TIMEFRAMES macd时间周期 =0;
input int 快速EMA=12;
input int 慢速EMA=26;
input int MACDSMA=9;

input string MACD反转提前平仓参数 = "===== MACD反转提前平仓参数=====";
input bool   MACD反转提前平仓开关 = true;
input int    MACD反向扩张连续根数 = 3;
input bool   MACD反转平仓打印日志 = true;

input string 趋势开仓参数="===== SuperTrend开仓参数 =====";
input ENUM_TIMEFRAMES 趋势开仓时间周期 = PERIOD_CURRENT;
input int 趋势开仓ATR周期 = 10;
input double 趋势开仓倍数 = 3.0;
input string 空头趋势开仓参数="===== 空头SuperTrend开仓参数 =====";
input ENUM_TIMEFRAMES 空头趋势开仓时间周期 = PERIOD_H4;
input int 空头趋势开仓ATR周期 = 10;
input double 空头趋势开仓倍数 = 3.0;
input int 均线之上多少点下多单 =200;
input int 均线之下多少点下空单 =200;
input double 手数系数=1;
int 首单间距=100;
input double 首单下单手数=0.01;
input double 首单止盈点数=0;
//================ 动态间距参数 =================//
// 顺势加仓间距参数
input ENUM_TIMEFRAMES 顺势ATR周期 = PERIOD_M5;
input int 顺势ATR长度 = 14;
input double 顺势ATR系数 = 1.2;         // ATR系数
input double 顺势固定间距点数 = 200;    // 固定间距
input double 顺势最小间距点数 = 50;     // 最小顺势间距
//--- 逆势挂单移动（ATR）
input ENUM_TIMEFRAMES 逆势ATR周期 = PERIOD_M5;
input int 逆势ATR长度 = 14;
input double 逆势ATR系数 = 2.0;
input double 逆势最小间距点数 = 150;
input int 顺势止盈点数=300;
input int 逆势止盈点数=200;
input int 挂单回调点数 =80;

input bool 逆势开关=true;
input int 逆势多单个数=40;
input int 逆势空单个数=40;
input double 逆势第1单手数=0.01;
input double 逆势第2单手数=0.04;
input double 逆势第3单手数=0.09;
input double 逆势第4单手数=0.16;
input double 逆势第5单手数=0.25;
input double 逆势第6单手数=0.36;
input double 逆势第7单手数=0.49;
input double 逆势第8单手数=0.64;
input double 逆势第9单手数=0.81;
input double 逆势第10单手数=1;
input double 逆势第11单手数=1.21;
input double 逆势第12单手数=1.44;
input double 逆势第13单手数=1.69;
input double 逆势第14单手数=1.96;
input double 逆势第15单手数=2.25;
input double 逆势第16单手数=2.56;
input double 逆势第17单手数=2.89;
input double 逆势第18单手数=3.24;
input double 逆势第19单手数=3.61;
input double 逆势第20单手数=4;
input double 逆势第21单手数=4.41;
input double 逆势第22单手数=4.84;
input double 逆势第23单手数=5.29;
input double 逆势第24单手数=5.76;
input double 逆势第25单手数=6.25;
input double 逆势第26单手数=6.76;
input double 逆势第27单手数=7.29;
input double 逆势第28单手数=7.84;
input double 逆势第29单手数=8.41;
input double 逆势第30单手数=9;
input double 逆势第31单手数=9.61;
input double 逆势第32单手数=10;
input double 逆势第33单手数=10;
input double 逆势第34单手数=10;
input double 逆势第35单手数=10;
input double 逆势第36单手数=10;
input double 逆势第37单手数=10;
input double 逆势第38单手数=10;
input double 逆势第39单手数=10;
input double 逆势第40单手数=10;
input double 逆势第41单手数=10;
input double 逆势第42单手数=10;
input double 逆势第43单手数=10;
input double 逆势第44单手数=10;
input double 逆势第45单手数=10;
input double 逆势第46单手数=10;
input double 逆势第47单手数=10;
input double 逆势第48单手数=10;
input double 逆势第49单手数=10;
input double 逆势第50单手数=10;
input double 逆势第50单以后手数=10;
input bool 顺势开关=true;
input int 顺势多单个数=20;
input int 顺势空单个数=20;
input double 顺势第1单手数=0.01;
input double 顺势第2单手数=0.04;
input double 顺势第3单手数=0.09;
input double 顺势第4单手数=0.16;
input double 顺势第5单手数=0.25;
input double 顺势第6单手数=0.36;
input double 顺势第7单手数=0.49;
input double 顺势第8单手数=0.64;
input double 顺势第9单手数=0.81;
input double 顺势第10单手数=1;
input double 顺势第11单手数=1.21;
input double 顺势第12单手数=1.44;
input double 顺势第13单手数=1.69;
input double 顺势第14单手数=1.96;
input double 顺势第15单手数=2.25;
input double 顺势第16单手数=2.56;
input double 顺势第17单手数=2.89;
input double 顺势第18单手数=3.24;
input double 顺势第19单手数=3.61;
input double 顺势第20单手数=4;
input double 顺势第21单手数=4.41;
input double 顺势第22单手数=4.84;
input double 顺势第23单手数=5.29;
input double 顺势第24单手数=5.76;
input double 顺势第25单手数=6.25;
input double 顺势第26单手数=6.76;
input double 顺势第27单手数=7.29;
input double 顺势第28单手数=7.84;
input double 顺势第29单手数=8.41;
input double 顺势第30单手数=9;
input double 顺势第31单手数=10;
input double 顺势第32单手数=10;
input double 顺势第33单手数=10;
input double 顺势第34单手数=10;
input double 顺势第35单手数=10;
input double 顺势第36单手数=10;
input double 顺势第37单手数=10;
input double 顺势第38单手数=10;
input double 顺势第39单手数=10;
input double 顺势第40单手数=10;
input double 顺势第41单手数=10;
input double 顺势第42单手数=10;
input double 顺势第43单手数=10;
input double 顺势第44单手数=10;
input double 顺势第45单手数=10;
input double 顺势第46单手数=10;
input double 顺势第47单手数=10;
input double 顺势第48单手数=10;
input double 顺势第49单手数=10;
input double 顺势第50单手数=10;
input double 顺势第50单以后手数=10;

input string 注释="EA";


input bool 整体移动止损开关 =true;
input int  大于几单=5;
input int  顺势整体移动止损启动点=100;

input int  顺势整体移动止损回调点=50;

input int  逆势整体移动止损启动点=100;

input int  逆势整体移动止损回调点=50;

input bool 整体亏损金额暂停EA开关=true;
input double 整体亏损金额多少暂停EA=0;

input string Campaign回撤参数="===== Campaign浮盈高水位回撤管理 =====";
input bool Campaign回撤管理开关=false;
input double Campaign最大回撤金额M=0.0;
input bool Campaign打印日志=true;

input string 扩展风控参数="===== 账户、Group与M2分层风控 =====";
input bool 账户净值回撤保护开关=false;
input double 账户回撤暂停百分比=20.0;
input double 账户回撤全平百分比=30.0;
input bool 账户保护冷却至Campaign结束=true;
input bool Group手数上限开关=false;
input double Group最大累计开仓手数=15.0;
input bool CampaignM2减仓开关=false;
input double CampaignM2金额=35000.0;
input double CampaignM2最大层减仓百分比=50.0;
input double 顺势手数系数=1.0;
input bool 扩展风控打印日志=true;













int 多单;
int 空单;
int 多运行;
int 空运行;


double 空金额;
double 多金额;

double 多单锁仓手数;

int 时间;
double 空单锁仓手数;

enum 时间选择
  {
   北京时间=1,系统时间=2,
  };

int Time10;
 时间选择 时间使用方式=北京时间;
bool 时间控制开关= true;
 double  下单手数=0.01;
 int 间隔几秒下单=5;

 string EA开始时间="00:00";
 string EA结束时间="23:59";
 string EA开始时间1="00:00";
 string EA结束时间1="05:00";
 string EA平仓开始时间1="05:00";
 string EA平仓结束时间1="05:02";
 bool 时间1平仓开关=false;
 string EA开始时间2="09:00";
 string EA结束时间2="15:00";
 string EA平仓开始时间2="15:00";
 string EA平仓结束时间2="15:02";
 bool 时间2平仓开关=false;
 string EA开始时间3="16:00";
 string EA结束时间3="23:00";
 string EA平仓开始时间3="23:00";
 string EA平仓结束时间3="23:02";
 bool 时间3平仓开关=false;
 string 下单参数单="===  下单参数单===";
enum 转向后操作
  {
   只做多=0,
   只做空=1,
   多空都做=2,
   多空都不做=3,
  };
//--- input parameters
 转向后操作      做单选择        = 2;
 double  点差大于多少不执行=2099990;

 double 下单系数=1;
int 周几不运行=100;

double 盈利多少平仓=0;

bool 盈利出局开关=false;




 double 单边最大盈利金额 =500;
double 最大盈利金额 =0;

 double 每一单至少间隔多少秒 =60;



double 多单间隔;
double 空单间隔;
double 大于层数最后一单出局金额系数=100;

int 大于第几单加仓间隔=7;
int 大于第几单加仓间隔为多少=500;

 int 最大加仓次数=50;
double 锁仓倍数=1.5;
int 锁仓次数=50;

double 空单手数;
double 多单手数;

 bool 资金管理开关=false;
 bool 止损暂停EA开关=true;
 double 整体亏损多少金额平仓=500;
 double 整体盈利多少金额平仓=500;
input int magic=345;
int 锁单magic;
datetime buytime=0;
datetime selltime=0;
int aaa;
int bbb;

datetime DebugBuyBarTime = 0;
datetime DebugSellBarTime = 0;
datetime DebugMACDBarTime = 0;

datetime MACD反转提前平仓_上次触发K线时间_多 = 0;
datetime MACD反转提前平仓_上次触发K线时间_空 = 0;

input int 平仓补检查秒 = 3;   // 平仓后锁定并补检查的秒数

bool 平仓锁_多 = false;
bool 平仓锁_空 = false;

datetime 平仓锁到期_多 = 0;
datetime 平仓锁到期_空 = 0;

int 上次多持仓数 = 0;
int 上次空持仓数 = 0;

enum ENUM_CAMPAIGN_DIRECTION
  {
   CAMPAIGN_DIRECTION_NONE = 0,
   CAMPAIGN_DIRECTION_BUY  = 1,
   CAMPAIGN_DIRECTION_SELL = -1
  };

ENUM_CAMPAIGN_DIRECTION Campaign方向 = CAMPAIGN_DIRECTION_NONE;
ENUM_CAMPAIGN_DIRECTION Campaign待切换方向 = CAMPAIGN_DIRECTION_NONE;
datetime Campaign开始时间 = 0;
datetime Campaign上次方向K线时间 = 0;
double Campaign已实现R = 0.0;
double Campaign浮动F = 0.0;
double Campaign动态净值N = 0.0;
double Campaign浮盈高水位 = 0.0;
double Campaign当前回撤DD = 0.0;
bool Campaign已触发M = false;
bool Campaign方向切换中 = false;
bool Campaign等待安全启动 = false;
bool Campaign状态已初始化 = false;
long Campaign编号 = 0;
long Campaign组编号 = 0;
bool Campaign组运行中 = false;
double Group累计开仓手数 = 0.0;
bool Group上限已记录 = false;
bool Campaign已触发M2 = false;
string Campaign全局变量前缀 = "";

double 账户净值高水位 = 0.0;
double 账户当前净值 = 0.0;
double 账户当前回撤金额 = 0.0;
double 账户当前回撤百分比 = 0.0;
bool 账户风控暂停新风险 = false;
bool 账户风控已全平 = false;
string 账户风控全局变量前缀 = "";

//================ 账户、Group与M2扩展风控 ================//
void 账户风控保存状态()
  {
   if(账户风控全局变量前缀=="" || MQLInfoInteger(MQL_TESTER))
      return;
   GlobalVariableSet(账户风控全局变量前缀+"EHIGH",账户净值高水位);
   GlobalVariableSet(账户风控全局变量前缀+"COOL",账户风控暂停新风险 ? 1.0 : 0.0);
   GlobalVariableSet(账户风控全局变量前缀+"FULL",账户风控已全平 ? 1.0 : 0.0);
   GlobalVariablesFlush();
  }

void 账户风控初始化()
  {
   账户当前净值=AccountInfoDouble(ACCOUNT_EQUITY);
   账户净值高水位=账户当前净值;
   账户当前回撤金额=0.0;
   账户当前回撤百分比=0.0;
   账户风控暂停新风险=false;
   账户风控已全平=false;
   账户风控全局变量前缀="ACC_RISK_V2_CAMPAIGN_COOLDOWN_"+
                         IntegerToString((int)AccountInfoInteger(ACCOUNT_LOGIN))+"_"+
                         _Symbol+"_"+IntegerToString(magic)+"_";

   if(!MQLInfoInteger(MQL_TESTER) && GlobalVariableCheck(账户风控全局变量前缀+"EHIGH"))
     {
      账户净值高水位=MathMax(账户当前净值,GlobalVariableGet(账户风控全局变量前缀+"EHIGH"));
      if(GlobalVariableCheck(账户风控全局变量前缀+"COOL"))
         账户风控暂停新风险=(GlobalVariableGet(账户风控全局变量前缀+"COOL")>0.5);
      if(GlobalVariableCheck(账户风控全局变量前缀+"FULL"))
         账户风控已全平=(GlobalVariableGet(账户风控全局变量前缀+"FULL")>0.5);
     }
   账户风控保存状态();
  }

void 账户风控开始新Campaign()
  {
   bool was_cooling=(账户风控暂停新风险 || 账户风控已全平);
   bool was_full=账户风控已全平;
   账户当前净值=AccountInfoDouble(ACCOUNT_EQUITY);
   账户净值高水位=账户当前净值;
   账户当前回撤金额=0.0;
   账户当前回撤百分比=0.0;
   账户风控暂停新风险=false;
   账户风控已全平=false;
   账户风控保存状态();
   if(was_cooling && 扩展风控打印日志)
      Print("账户风控Campaign冷却结束：SuperTrend方向已切换并启动新Campaign，恢复新开仓。 Previous=",
            (was_full ? "30%全平" : "20%暂停"),
            " NewHigh=",DoubleToString(账户净值高水位,2));
  }

bool 账户风控维护()
  {
   if(!账户净值回撤保护开关)
     {
      账户风控暂停新风险=false;
      账户风控已全平=false;
      return false;
     }

   账户当前净值=AccountInfoDouble(ACCOUNT_EQUITY);

   // 保护触发后锁定至当前Campaign结束；锁定期间不再移动高水位，也不在本Campaign内自动恢复。
    if(账户风控暂停新风险 || 账户风控已全平)
      {
       账户当前回撤金额=MathMax(0.0,账户净值高水位-账户当前净值);
       账户当前回撤百分比=(账户净值高水位>0.0 ? 100.0*账户当前回撤金额/账户净值高水位 : 0.0);
       Campaign删除全部挂单();

       // 20%暂停后仍需持续监测30%全平线。高水位保持锁定，不在本Campaign内重置。
       if(!账户风控已全平 &&
          账户回撤全平百分比>0.0 &&
          账户当前回撤百分比+0.0000001>=账户回撤全平百分比)
         {
          账户风控已全平=true;
          if(扩展风控打印日志)
             Print("账户净值回撤在20%暂停期间达到全平线，升级为全平锁定：High=",DoubleToString(账户净值高水位,2),
                   " Equity=",DoubleToString(账户当前净值,2),
                   " DD=",DoubleToString(账户当前回撤金额,2),
                   " DD%=",DoubleToString(账户当前回撤百分比,2),
                   " Full%=",DoubleToString(账户回撤全平百分比,2));
          请求双向平仓并锁定();
          账户风控保存状态();
          return true;
         }

       if(账户风控已全平 && Campaign持仓数量()>0)
         {
          请求双向平仓并锁定();
         return true;
        }
      // 持仓清空后必须继续执行Campaign方向检测，方向切换时才解除冷却。
      return false;
     }

   if(账户当前净值>账户净值高水位)
     {
      账户净值高水位=账户当前净值;
      账户风控保存状态();
     }

   账户当前回撤金额=MathMax(0.0,账户净值高水位-账户当前净值);
   账户当前回撤百分比=(账户净值高水位>0.0 ? 100.0*账户当前回撤金额/账户净值高水位 : 0.0);

   if(账户回撤全平百分比>0.0 && 账户当前回撤百分比+0.0000001>=账户回撤全平百分比)
     {
      账户风控已全平=true;
      账户风控暂停新风险=true;
      if(扩展风控打印日志)
         Print("账户净值回撤达到全平线，进入当前Campaign冷却：High=",DoubleToString(账户净值高水位,2),
               " Equity=",DoubleToString(账户当前净值,2),
               " DD=",DoubleToString(账户当前回撤金额,2),
               " DD%=",DoubleToString(账户当前回撤百分比,2),
               " Full%=",DoubleToString(账户回撤全平百分比,2));
      Campaign删除全部挂单();
      请求双向平仓并锁定();
      账户风控保存状态();
      return true;
     }

   if(账户回撤暂停百分比>0.0 && 账户当前回撤百分比+0.0000001>=账户回撤暂停百分比)
     {
      账户风控暂停新风险=true;
      if(扩展风控打印日志)
         Print("账户净值回撤达到暂停线，进入当前Campaign冷却：High=",DoubleToString(账户净值高水位,2),
               " Equity=",DoubleToString(账户当前净值,2),
               " DD=",DoubleToString(账户当前回撤金额,2),
               " DD%=",DoubleToString(账户当前回撤百分比,2),
               " Pause%=",DoubleToString(账户回撤暂停百分比,2));
      Campaign删除全部挂单();
      账户风控保存状态();
     }
   return false;
  }
bool Group风控允许下单(double lots)
  {
   if(!Group手数上限开关 || Group最大累计开仓手数<=0.0)
      return true;
   if(Group累计开仓手数+lots<=Group最大累计开仓手数+0.0000001)
      return true;
   if(!Group上限已记录 && 扩展风控打印日志)
     {
      Group上限已记录=true;
      Print("Group累计开仓手数达到上限，拒绝新单。Group=",Campaign组编号,
            " Used=",DoubleToString(Group累计开仓手数,2),
            " Request=",DoubleToString(lots,2),
            " Limit=",DoubleToString(Group最大累计开仓手数,2));
     }
   return false;
  }

void Group记录新开成交(ulong deal_ticket)
  {
   if(!HistoryDealSelect(deal_ticket))
      return;
   if(HistoryDealGetString(deal_ticket,DEAL_SYMBOL)!=_Symbol ||
      HistoryDealGetInteger(deal_ticket,DEAL_MAGIC)!=magic)
      return;
   ENUM_DEAL_ENTRY entry=(ENUM_DEAL_ENTRY)HistoryDealGetInteger(deal_ticket,DEAL_ENTRY);
   if(entry!=DEAL_ENTRY_IN && entry!=DEAL_ENTRY_INOUT)
      return;

   if(!Campaign组运行中)
     {
      Campaign组运行中=true;
      Campaign组编号++;
      Group累计开仓手数=0.0;
      Group上限已记录=false;
      if(Campaign打印日志)
         Print("Campaign #",Campaign编号," Group #",Campaign组编号," 已开始");
     }
   Group累计开仓手数+=HistoryDealGetDouble(deal_ticket,DEAL_VOLUME);
   Campaign保存状态();
  }

bool 减仓最大持仓层(double percent)
  {
   ulong max_ticket=0;
   double max_volume=0.0;
   ENUM_POSITION_TYPE max_type=POSITION_TYPE_BUY;
   for(int i=PositionsTotal()-1;i>=0;i--)
     {
      ulong ticket=PositionGetTicket(i);
      if(ticket==0 || PositionGetString(POSITION_SYMBOL)!=_Symbol ||
         PositionGetInteger(POSITION_MAGIC)!=magic)
         continue;
      double volume=PositionGetDouble(POSITION_VOLUME);
      if(volume>max_volume)
        {
         max_volume=volume;
         max_ticket=ticket;
         max_type=(ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
        }
     }
   if(max_ticket==0 || max_volume<=0.0)
      return false;

   double step=SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_STEP);
   double min_volume=SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_MIN);
   double close_volume=MathFloor((max_volume*percent/100.0)/step+0.0000001)*step;
   close_volume=NormalizeDouble(close_volume,8);
   if(close_volume<min_volume)
      close_volume=min_volume;
   if(max_volume-close_volume>0.0 && max_volume-close_volume<min_volume)
      close_volume=max_volume;
   close_volume=MathMin(close_volume,max_volume);

   MqlTradeRequest request={};
   MqlTradeResult result={};
   request.action=TRADE_ACTION_DEAL;
   request.symbol=_Symbol;
   request.position=max_ticket;
   request.volume=close_volume;
   request.magic=magic;
   request.deviation=100;
   request.type_filling=ORDER_FILLING_IOC;
   request.type=(max_type==POSITION_TYPE_BUY ? ORDER_TYPE_SELL : ORDER_TYPE_BUY);
   request.price=(request.type==ORDER_TYPE_SELL ? SymbolInfoDouble(_Symbol,SYMBOL_BID) : SymbolInfoDouble(_Symbol,SYMBOL_ASK));
   request.comment="Campaign M2 reduce";
   ResetLastError();
   bool sent=OrderSend(request,result);
   bool done=(sent && (result.retcode==TRADE_RETCODE_DONE || result.retcode==TRADE_RETCODE_DONE_PARTIAL));
   Print("Campaign M2最大层减仓：ticket=",max_ticket,
         " original=",DoubleToString(max_volume,2),
         " close=",DoubleToString(close_volume,2),
         " percent=",DoubleToString(percent,1),
         " retcode=",result.retcode,
         " error=",GetLastError());
   return done;
  }

void Campaign检查M2触发()
  {
   if(!CampaignM2减仓开关 || CampaignM2金额<=0.0 || Campaign已触发M2 ||
      !Campaign已触发M || Campaign方向切换中 || Campaign等待安全启动)
      return;
   if(Campaign当前回撤DD+0.0000001<CampaignM2金额)
      return;

   Campaign已触发M2=true;
   Campaign删除全部挂单();
   bool reduced=减仓最大持仓层(CampaignM2最大层减仓百分比);
   Campaign保存状态();
   Print("Campaign M2已触发：Campaign=",Campaign编号,
         " DD=",DoubleToString(Campaign当前回撤DD,2),
         " M2=",DoubleToString(CampaignM2金额,2),
         " Reduce%=",DoubleToString(CampaignM2最大层减仓百分比,1),
         " Success=",reduced);
  }
//huaduixiang hdx;
MqlRates rate[];
bool j1,j2,j3,j4,j5;
//================ Campaign浮盈高水位回撤管理 ================//
bool Campaign功能启用()
  {
   return(Campaign回撤管理开关 && Campaign最大回撤金额M > 0.0);
  }

string Campaign方向文字(ENUM_CAMPAIGN_DIRECTION direction)
  {
   if(direction == CAMPAIGN_DIRECTION_BUY)  return "多";
   if(direction == CAMPAIGN_DIRECTION_SELL) return "空";
   return "未确定";
  }

void Campaign建立全局变量前缀()
  {
   // M2使用新的FHigh语义，避免误读旧版M1的已实现余额High。
   Campaign全局变量前缀 = "CAMP_M3_ACCRISK_" +
                         IntegerToString((int)AccountInfoInteger(ACCOUNT_LOGIN)) + "_" +
                         _Symbol + "_" + IntegerToString(magic) + "_";
  }

void Campaign保存状态()
  {
   if(!Campaign功能启用() || Campaign全局变量前缀 == "")
      return;

   GlobalVariableSet(Campaign全局变量前缀+"DIR",   (double)Campaign方向);
   GlobalVariableSet(Campaign全局变量前缀+"START", (double)Campaign开始时间);
   GlobalVariableSet(Campaign全局变量前缀+"R",     Campaign已实现R);
   GlobalVariableSet(Campaign全局变量前缀+"FHIGH",  Campaign浮盈高水位);
   GlobalVariableSet(Campaign全局变量前缀+"STOP",  Campaign已触发M ? 1.0 : 0.0);
   GlobalVariableSet(Campaign全局变量前缀+"TRANS", Campaign方向切换中 ? 1.0 : 0.0);
   GlobalVariableSet(Campaign全局变量前缀+"NEXT",  (double)Campaign待切换方向);
   GlobalVariableSet(Campaign全局变量前缀+"WAIT",  Campaign等待安全启动 ? 1.0 : 0.0);
   GlobalVariableSet(Campaign全局变量前缀+"CID",   (double)Campaign编号);
   GlobalVariableSet(Campaign全局变量前缀+"GID",   (double)Campaign组编号);
   GlobalVariableSet(Campaign全局变量前缀+"GRUN",  Campaign组运行中 ? 1.0 : 0.0);
   GlobalVariableSet(Campaign全局变量前缀+"M2STOP", Campaign已触发M2 ? 1.0 : 0.0);
   GlobalVariableSet(Campaign全局变量前缀+"GLOTS",  Group累计开仓手数);
   GlobalVariablesFlush();
  }

int Campaign持仓数量(ENUM_CAMPAIGN_DIRECTION direction=CAMPAIGN_DIRECTION_NONE)
  {
   int count=0;
   for(int i=PositionsTotal()-1; i>=0; i--)
     {
      if(PositionGetTicket(i)==0)
         continue;
      if(PositionGetString(POSITION_SYMBOL)!=_Symbol ||
         PositionGetInteger(POSITION_MAGIC)!=magic)
         continue;

      ENUM_POSITION_TYPE type=(ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
      if(direction==CAMPAIGN_DIRECTION_BUY && type!=POSITION_TYPE_BUY)
         continue;
      if(direction==CAMPAIGN_DIRECTION_SELL && type!=POSITION_TYPE_SELL)
         continue;
      count++;
     }
   return count;
  }

bool Campaign是否为挂单类型(ENUM_ORDER_TYPE type)
  {
   return(type==ORDER_TYPE_BUY_LIMIT ||
          type==ORDER_TYPE_SELL_LIMIT ||
          type==ORDER_TYPE_BUY_STOP ||
          type==ORDER_TYPE_SELL_STOP ||
          type==ORDER_TYPE_BUY_STOP_LIMIT ||
          type==ORDER_TYPE_SELL_STOP_LIMIT);
  }

int Campaign挂单数量()
  {
   int count=0;
   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      ulong ticket=OrderGetTicket(i);
      if(ticket==0)
         continue;
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol ||
         OrderGetInteger(ORDER_MAGIC)!=magic)
         continue;
      if(Campaign是否为挂单类型((ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE)))
         count++;
     }
   return count;
  }

bool Campaign删除全部挂单()
  {
   bool all_removed=true;

   for(int i=OrdersTotal()-1; i>=0; i--)
     {
      ulong ticket=OrderGetTicket(i);
      if(ticket==0)
         continue;
      if(OrderGetString(ORDER_SYMBOL)!=_Symbol ||
         OrderGetInteger(ORDER_MAGIC)!=magic)
         continue;

      ENUM_ORDER_TYPE type=(ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
      if(!Campaign是否为挂单类型(type))
         continue;

      MqlTradeRequest request={};
      MqlTradeResult result={};
      request.action=TRADE_ACTION_REMOVE;
      request.order=ticket;

      ResetLastError();
      bool sent=OrderSend(request,result);
      if(!sent || result.retcode!=TRADE_RETCODE_DONE)
        {
         all_removed=false;
         Print("Campaign删除挂单失败 ticket=",ticket,
               " type=",EnumToString(type),
               " retcode=",result.retcode,
               " error=",GetLastError());
        }
      else if(Campaign打印日志)
         Print("Campaign已删除挂单 ticket=",ticket," type=",EnumToString(type));
     }

   return(all_removed && Campaign挂单数量()==0);
  }

double Campaign计算浮动净盈亏()
  {
   double value=0.0;
   for(int i=PositionsTotal()-1; i>=0; i--)
     {
      if(PositionGetTicket(i)==0)
         continue;
      if(PositionGetString(POSITION_SYMBOL)==_Symbol &&
         PositionGetInteger(POSITION_MAGIC)==magic)
         value += PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP);
     }
   return value;
  }

void Campaign从历史重建已实现()
  {
   if(Campaign开始时间<=0)
      return;

   datetime end_time=TimeCurrent();
   if(end_time<=0)
      end_time=TimeLocal();

   if(!HistorySelect(Campaign开始时间,end_time))
     {
      Print("Campaign HistorySelect失败 error=",GetLastError());
      return;
     }

   double running=0.0;
   int total=HistoryDealsTotal();

   for(int i=0; i<total; i++)
     {
      ulong ticket=HistoryDealGetTicket(i);
      if(ticket==0)
         continue;
      if(HistoryDealGetString(ticket,DEAL_SYMBOL)!=_Symbol ||
         HistoryDealGetInteger(ticket,DEAL_MAGIC)!=magic)
         continue;

      running += HistoryDealGetDouble(ticket,DEAL_PROFIT)
               + HistoryDealGetDouble(ticket,DEAL_SWAP)
               + HistoryDealGetDouble(ticket,DEAL_COMMISSION)
               + HistoryDealGetDouble(ticket,DEAL_FEE);
     }

   Campaign已实现R=running;
  }

bool GetSuperTrendState(const int handle,const int shift,double &line_value,int &trend_direction)
  {
   line_value=0.0;
   trend_direction=0;
   if(handle==INVALID_HANDLE || BarsCalculated(handle)<=shift)
      return false;

   double up[],down[];
   ArraySetAsSeries(up,true);
   ArraySetAsSeries(down,true);
   ResetLastError();
   if(CopyBuffer(handle,0,shift,1,up)!=1 || CopyBuffer(handle,1,shift,1,down)!=1)
     {
      Print("SuperTrend CopyBuffer失败 handle=",handle," shift=",shift," err=",GetLastError());
      return false;
     }

   if(up[0]!=EMPTY_VALUE && MathIsValidNumber(up[0]))
     {
      line_value=up[0];
      trend_direction=1;
      return true;
     }
   if(down[0]!=EMPTY_VALUE && MathIsValidNumber(down[0]))
     {
      line_value=down[0];
      trend_direction=-1;
      return true;
     }
   return false;
  }

ENUM_CAMPAIGN_DIRECTION Campaign获取确认方向()
  {
   double trend_value=0.0;
   int trend_direction=0;
   if(!GetSuperTrendState(superTrendHandle_方向,1,trend_value,trend_direction))
      return CAMPAIGN_DIRECTION_NONE;
   if(trend_direction>0)
      return CAMPAIGN_DIRECTION_BUY;
   if(trend_direction<0)
      return CAMPAIGN_DIRECTION_SELL;
   return CAMPAIGN_DIRECTION_NONE;
  }

void Campaign开始新周期(ENUM_CAMPAIGN_DIRECTION direction)
  {
   if(direction==CAMPAIGN_DIRECTION_NONE)
      return;

   Campaign方向=direction;
   Campaign待切换方向=CAMPAIGN_DIRECTION_NONE;
   Campaign开始时间=TimeCurrent();
   if(Campaign开始时间<=0)
      Campaign开始时间=TimeLocal();

   Campaign已实现R=0.0;
   Campaign浮动F=0.0;
   Campaign动态净值N=0.0;
   Campaign浮盈高水位=0.0;
   Campaign当前回撤DD=0.0;
   Campaign已触发M=false;
   Campaign已触发M2=false;
   Group累计开仓手数=0.0;
   Campaign方向切换中=false;
   Campaign等待安全启动=false;
   Campaign组运行中=false;
   Campaign编号++;
   账户风控开始新Campaign();
   Campaign保存状态();

   if(Campaign打印日志)
      Print("Campaign #",Campaign编号," 已启动，方向=",Campaign方向文字(Campaign方向));
  }

void Campaign初始化管理()
  {
   Campaign状态已初始化=true;
   if(!Campaign功能启用())
      return;

   Campaign建立全局变量前缀();

   bool saved=GlobalVariableCheck(Campaign全局变量前缀+"START") &&
              GlobalVariableCheck(Campaign全局变量前缀+"DIR");

   if(saved)
     {
      Campaign方向=(ENUM_CAMPAIGN_DIRECTION)(int)GlobalVariableGet(Campaign全局变量前缀+"DIR");
      Campaign开始时间=(datetime)(long)GlobalVariableGet(Campaign全局变量前缀+"START");
      if(GlobalVariableCheck(Campaign全局变量前缀+"R"))
         Campaign已实现R=GlobalVariableGet(Campaign全局变量前缀+"R");
      if(GlobalVariableCheck(Campaign全局变量前缀+"FHIGH"))
         Campaign浮盈高水位=GlobalVariableGet(Campaign全局变量前缀+"FHIGH");
      else
         Campaign浮盈高水位=MathMax(0.0,Campaign计算浮动净盈亏());
      if(GlobalVariableCheck(Campaign全局变量前缀+"STOP"))
         Campaign已触发M=(GlobalVariableGet(Campaign全局变量前缀+"STOP")>0.5);
      if(GlobalVariableCheck(Campaign全局变量前缀+"TRANS"))
         Campaign方向切换中=(GlobalVariableGet(Campaign全局变量前缀+"TRANS")>0.5);
      if(GlobalVariableCheck(Campaign全局变量前缀+"NEXT"))
         Campaign待切换方向=(ENUM_CAMPAIGN_DIRECTION)(int)GlobalVariableGet(Campaign全局变量前缀+"NEXT");
      if(GlobalVariableCheck(Campaign全局变量前缀+"WAIT"))
         Campaign等待安全启动=(GlobalVariableGet(Campaign全局变量前缀+"WAIT")>0.5);
      if(GlobalVariableCheck(Campaign全局变量前缀+"CID"))
         Campaign编号=(long)GlobalVariableGet(Campaign全局变量前缀+"CID");
      if(GlobalVariableCheck(Campaign全局变量前缀+"GID"))
         Campaign组编号=(long)GlobalVariableGet(Campaign全局变量前缀+"GID");
      if(GlobalVariableCheck(Campaign全局变量前缀+"GRUN"))
         Campaign组运行中=(GlobalVariableGet(Campaign全局变量前缀+"GRUN")>0.5);
      if(GlobalVariableCheck(Campaign全局变量前缀+"M2STOP"))
         Campaign已触发M2=(GlobalVariableGet(Campaign全局变量前缀+"M2STOP")>0.5);
      if(GlobalVariableCheck(Campaign全局变量前缀+"GLOTS"))
         Group累计开仓手数=GlobalVariableGet(Campaign全局变量前缀+"GLOTS");

      Campaign从历史重建已实现();
      if(Campaign打印日志)
         Print("Campaign状态已恢复：#",Campaign编号,
               " 方向=",Campaign方向文字(Campaign方向),
               " R=",DoubleToString(Campaign已实现R,2),
               " FHigh=",DoubleToString(Campaign浮盈高水位,2),
               " Stop=",Campaign已触发M);
     }
   else
     {
      Campaign等待安全启动=(Campaign持仓数量()>0 || Campaign挂单数量()>0);
      if(!Campaign等待安全启动)
         Campaign开始新周期(Campaign获取确认方向());
      else
        {
         Campaign保存状态();
         Print("Campaign首次启用时检测到既有持仓或挂单：等待自然清空后安全启动，不接管历史浮亏。");
        }
     }

   Campaign上次方向K线时间=iTime(_Symbol,趋势方向时间周期,1);
  }

void Campaign更新Group状态()
  {
   bool has_positions=(Campaign持仓数量()>0);
   if(has_positions && !Campaign组运行中)
     {
      Campaign组运行中=true;
      Campaign组编号++;
      Group累计开仓手数=0.0;
      Group上限已记录=false;
      Campaign保存状态();
      if(Campaign打印日志)
         Print("Campaign #",Campaign编号," Group #",Campaign组编号," 已开始");
     }
   else if(!has_positions && Campaign组运行中)
     {
      Campaign组运行中=false;
      Campaign保存状态();
      if(Campaign打印日志)
         Print("Campaign #",Campaign编号," Group #",Campaign组编号," 已结束，累计开仓手数=",DoubleToString(Group累计开仓手数,2));
     }
  }

void Campaign更新回撤统计()
  {
   Campaign浮动F=Campaign计算浮动净盈亏();
   Campaign动态净值N=Campaign已实现R+Campaign浮动F;

   double previous_high=Campaign浮盈高水位;
   Campaign浮盈高水位=MathMax(Campaign浮盈高水位,Campaign浮动F);
   Campaign当前回撤DD=MathMax(0.0,Campaign浮盈高水位-Campaign动态净值N);

   // FHigh无法从成交历史重建；每次创新高时立即持久化，降低异常退出后的状态损失。
   if(Campaign浮盈高水位>previous_high+0.0000001)
      Campaign保存状态();
  }

void Campaign检查M触发()
  {
   if(Campaign已触发M || Campaign方向切换中 || Campaign等待安全启动)
      return;

   if(Campaign当前回撤DD+0.0000001 < Campaign最大回撤金额M)
      return;

   Campaign已触发M=true;
   Campaign保存状态();
   Print("Campaign浮盈高水位回撤达到M，停止本Campaign全部新开仓并删除挂单；既有持仓继续按原逻辑管理。 Campaign=",
         Campaign编号,
         " R=",DoubleToString(Campaign已实现R,2),
         " F=",DoubleToString(Campaign浮动F,2),
         " N=",DoubleToString(Campaign动态净值N,2),
         " FHigh=",DoubleToString(Campaign浮盈高水位,2),
         " DD=",DoubleToString(Campaign当前回撤DD,2),
         " M=",DoubleToString(Campaign最大回撤金额M,2));
   Campaign删除全部挂单();
  }

bool Campaign允许新风险()
  {
   if(账户风控暂停新风险 || 账户风控已全平)
      return false;
   if(!Campaign功能启用())
      return true;
   if(!Campaign状态已初始化)
      return false;
   return(!Campaign已触发M &&
          !Campaign方向切换中 &&
          !Campaign等待安全启动 &&
          Campaign方向!=CAMPAIGN_DIRECTION_NONE);
  }

void Campaign前置维护()
  {
   if(!Campaign功能启用())
      return;
   if(!Campaign状态已初始化)
      Campaign初始化管理();

   if(Campaign等待安全启动)
     {
      if(Campaign持仓数量()==0 && Campaign挂单数量()==0)
        {
         ENUM_CAMPAIGN_DIRECTION direction=Campaign获取确认方向();
         if(direction!=CAMPAIGN_DIRECTION_NONE)
            Campaign开始新周期(direction);
        }
      return;
     }

   Campaign更新Group状态();
   Campaign更新回撤统计();
   Campaign检查M触发();
   Campaign检查M2触发();

   if(Campaign已触发M || Campaign方向切换中)
      Campaign删除全部挂单();
  }

bool Campaign处理方向切换()
  {
   if(!Campaign功能启用() || Campaign等待安全启动)
      return false;

   if(Campaign方向切换中)
     {
      Campaign删除全部挂单();

      if(Campaign持仓数量()==0 && Campaign挂单数量()==0)
        {
         ENUM_CAMPAIGN_DIRECTION next_direction=Campaign待切换方向;
         Campaign从历史重建已实现();
         if(Campaign打印日志)
            Print("Campaign #",Campaign编号," 已结束，最终R=",
                  DoubleToString(Campaign已实现R,2),
                  " FHigh=",DoubleToString(Campaign浮盈高水位,2));
         Campaign开始新周期(next_direction);
         return false;
        }

      // 多空使用独立趋势参数后，Campaign方向可能与实际持仓方向短暂背离。
      // 切换中始终以真实持仓为准分别补平，避免只平Campaign旧方向而遗留反向仓位。
      int actual_buy_positions=Campaign持仓数量(CAMPAIGN_DIRECTION_BUY);
      int actual_sell_positions=Campaign持仓数量(CAMPAIGN_DIRECTION_SELL);
      if(actual_buy_positions>0 && !平仓锁_多)
         请求平多并锁定();
      if(actual_sell_positions>0 && !平仓锁_空)
         请求平空并锁定();
      return true;
     }

   datetime closed_bar=iTime(_Symbol,趋势方向时间周期,1);
   if(closed_bar<=0 || closed_bar==Campaign上次方向K线时间)
      return false;
   Campaign上次方向K线时间=closed_bar;

   ENUM_CAMPAIGN_DIRECTION current_direction=Campaign获取确认方向();
   if(current_direction==CAMPAIGN_DIRECTION_NONE)
      return false;

   if(Campaign方向==CAMPAIGN_DIRECTION_NONE)
     {
      if(Campaign持仓数量()==0 && Campaign挂单数量()==0)
         Campaign开始新周期(current_direction);
      return false;
     }

   if(current_direction==Campaign方向)
      return false;

   Campaign方向切换中=true;
   Campaign待切换方向=current_direction;
   Campaign保存状态();

   int actual_buy_positions=Campaign持仓数量(CAMPAIGN_DIRECTION_BUY);
   int actual_sell_positions=Campaign持仓数量(CAMPAIGN_DIRECTION_SELL);
   Print("Campaign方向确认切换：旧方向=",Campaign方向文字(Campaign方向),
         " 新方向=",Campaign方向文字(current_direction),
         "。删除旧挂单并按实际持仓方向分别平仓。 BUY=",actual_buy_positions,
         " SELL=",actual_sell_positions);

   Campaign删除全部挂单();
   if(actual_buy_positions>0 && !平仓锁_多)
      请求平多并锁定();
   if(actual_sell_positions>0 && !平仓锁_空)
      请求平空并锁定();
   return true;
  }

void OnTradeTransaction(const MqlTradeTransaction &trans,
                        const MqlTradeRequest &request,
                        const MqlTradeResult &result)
  {
   if(!Campaign功能启用() || !Campaign状态已初始化 ||
      Campaign等待安全启动 || Campaign开始时间<=0)
      return;

   if(trans.type==TRADE_TRANSACTION_DEAL_ADD && trans.deal>0)
     {
      Group记录新开成交(trans.deal);
      Campaign从历史重建已实现();
      Campaign更新回撤统计();
      Campaign检查M触发();
      Campaign检查M2触发();
      Campaign保存状态();
     }
  }
int OnInit()
  {
    atrHandle_顺势 = iATR(_Symbol, 顺势ATR周期, 顺势ATR长度);
    atrHandle_逆势 = iATR(_Symbol, 逆势ATR周期, 逆势ATR长度);

   superTrendHandle_方向=iCustom(_Symbol,趋势方向时间周期,"SuperTrend",
                                  趋势方向ATR周期,趋势方向倍数,false,clrWhite,false);
   superTrendHandle_开仓=iCustom(_Symbol,趋势开仓时间周期,"SuperTrend",
                                  趋势开仓ATR周期,趋势开仓倍数,false,clrWhite,false);
   superTrendHandle_平仓=iCustom(_Symbol,趋势平仓时间周期,"SuperTrend",
                                  趋势平仓ATR周期,趋势平仓倍数,false,clrWhite,false);
   superTrendHandle_空头方向=iCustom(_Symbol,空头趋势方向时间周期,"SuperTrend",
                                      空头趋势方向ATR周期,空头趋势方向倍数,false,clrWhite,false);
   superTrendHandle_空头开仓=iCustom(_Symbol,空头趋势开仓时间周期,"SuperTrend",
                                      空头趋势开仓ATR周期,空头趋势开仓倍数,false,clrWhite,false);
   superTrendHandle_空头平仓=iCustom(_Symbol,空头趋势平仓时间周期,"SuperTrend",
                                      空头趋势平仓ATR周期,空头趋势平仓倍数,false,clrWhite,false);
   if(superTrendHandle_方向==INVALID_HANDLE ||
      superTrendHandle_开仓==INVALID_HANDLE ||
      superTrendHandle_平仓==INVALID_HANDLE ||
      superTrendHandle_空头方向==INVALID_HANDLE ||
      superTrendHandle_空头开仓==INVALID_HANDLE ||
      superTrendHandle_空头平仓==INVALID_HANDLE)
     {
      Print("SuperTrend初始化失败，EA停止加载。请确认 MQL5\\Indicators\\SuperTrend.ex5 已部署。错误码=",GetLastError());
      return(INIT_FAILED);
     }

   Campaign初始化管理();
   账户风控初始化();

   if(atrHandle_顺势 == INVALID_HANDLE || atrHandle_逆势 == INVALID_HANDLE)
   {
     Print("ATR初始化失败，EA继续加载；顺势间距/逆势间距将使用固定或最小间距兜底。错误码=", GetLastError());
   }
   
   macdHandle_自定义 = iCustom(_Symbol, macd时间周期, "MACD双线变色", 快速EMA, 慢速EMA, MACDSMA);
   自定义MACD句柄可用 = (macdHandle_自定义 != INVALID_HANDLE);

   if(!自定义MACD句柄可用)
   {
      Print("自定义MACD初始化失败，错误码=", GetLastError(),
            "。EA继续加载，但所有依赖MACD的开仓/平仓判断会暂停，并定时重试加载 MACD双线变色。请确认 MACD双线变色.ex5 位于 MQL5\\Indicators 目录，且编译架构兼容当前终端。 ");
   }
   else
   {
      Print("自定义MACD初始化成功：MACD双线变色");
   }

  EventSetTimer(1);
// button("开始","EA开始",20,70,80,20);
   button("duo","一键全平",20,100,80,20);
   button("kong","退出EA",20,130,80,20);




   button("平多单","平多",120,100,80,20);
   button("平空单","平空",120,130,80,20);






   return(INIT_SUCCEEDED);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
  {
   Campaign保存状态();
   EventKillTimer();

   if(macdHandle_自定义 != INVALID_HANDLE)
{
   IndicatorRelease(macdHandle_自定义);
   macdHandle_自定义 = INVALID_HANDLE;
}

if(atrHandle_顺势 != INVALID_HANDLE)
{
   IndicatorRelease(atrHandle_顺势);
   atrHandle_顺势 = INVALID_HANDLE;
}

if(atrHandle_逆势 != INVALID_HANDLE)
{
   IndicatorRelease(atrHandle_逆势);
   atrHandle_逆势 = INVALID_HANDLE;
}

if(superTrendHandle_方向 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_方向);
   superTrendHandle_方向 = INVALID_HANDLE;
}
if(superTrendHandle_开仓 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_开仓);
   superTrendHandle_开仓 = INVALID_HANDLE;
}
if(superTrendHandle_平仓 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_平仓);
   superTrendHandle_平仓 = INVALID_HANDLE;
}
if(superTrendHandle_空头方向 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_空头方向);
   superTrendHandle_空头方向 = INVALID_HANDLE;
}
if(superTrendHandle_空头开仓 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_空头开仓);
   superTrendHandle_空头开仓 = INVALID_HANDLE;
}
if(superTrendHandle_空头平仓 != INVALID_HANDLE)
{
   IndicatorRelease(superTrendHandle_空头平仓);
   superTrendHandle_空头平仓 = INVALID_HANDLE;
}
  
   ObjectDelete(0,"duo");
   ObjectDelete(0,"kong");

   ObjectDelete(0,"开始");
   ObjectDelete(0,"平多单");
   ObjectDelete(0,"平空单");

   ObjectDelete(0,"挂单");
   ObjectDelete(0,"多单利润");
   ObjectDelete(0,"空单利润");
   ObjectDelete(0,"总");
   ObjectDelete(0,"Campaign状态");
   ObjectDelete(0,"Campaign盈亏");
   ObjectDelete(0,"Campaign回撤");
  }
  
void OnTick()
{
  
}




bool 确保自定义MACD句柄()
{
   if(macdHandle_自定义 != INVALID_HANDLE)
   {
      自定义MACD句柄可用 = true;
      return true;
   }

   自定义MACD句柄可用 = false;

   datetime now = TimeCurrent();
   if(now <= 0)
      now = TimeLocal();

   // 避免每个tick重复创建句柄，每5秒重试一次
   if(上次自定义MACD重试时间 > 0 && now - 上次自定义MACD重试时间 < 5)
      return false;

   上次自定义MACD重试时间 = now;
   ResetLastError();

   macdHandle_自定义 = iCustom(_Symbol, macd时间周期, "MACD双线变色", 快速EMA, 慢速EMA, MACDSMA);

   if(macdHandle_自定义 == INVALID_HANDLE)
   {
      if(now - 上次MACD数据不足日志时间 >= 30)
      {
         上次MACD数据不足日志时间 = now;
         Print("自定义MACD句柄仍不可用，错误码=", GetLastError(),
               "。EA保持加载状态，但暂停依赖MACD的交易判断。请检查 MACD双线变色.ex5。 ");
      }
      return false;
   }

   自定义MACD句柄可用 = true;
   Print("自定义MACD重新加载成功：MACD双线变色");
   return true;
}

void 填充空MACD数组(double &arr[], int count)
{
   if(count < 1)
      count = 1;

   ArrayResize(arr, count);
   ArraySetAsSeries(arr, true);

   for(int i = 0; i < count; i++)
      arr[i] = 0.0;
}

int MACD(double &data0[],double &data1[],int count,string symbol,ENUM_TIMEFRAMES period,int fast_ema_period,int slow_ema_period,int signal_period,ENUM_APPLIED_PRICE applied_price)
{
   if(!确保自定义MACD句柄())
      return(-1);

   ArraySetAsSeries(data0,true);
   ArraySetAsSeries(data1,true);

   // 已确认：
   // buffer 0 = MACD柱体
   // buffer 2 = DIF
   // 注意：这里不再把 buffer 0 当成 DEA
   int a0 = CopyBuffer(macdHandle_自定义, 0, 0, count, data0);  // MACD柱体
   int a1 = CopyBuffer(macdHandle_自定义, 2, 0, count, data1);  // DIF

   if(a0 <= 0 || a1 <= 0)
   {
      datetime now = TimeCurrent();
      if(now <= 0)
         now = TimeLocal();

      if(now - 上次MACD数据不足日志时间 >= 30)
      {
         上次MACD数据不足日志时间 = now;
         Print("自定义MACD CopyBuffer失败或数据未准备好 a0=", a0, " a1=", a1,
               " err=", GetLastError(), "。本轮跳过依赖MACD的交易判断。 ");
      }
      return(-1);
   }

   return(MathMin(a0, a1));
}

int 获取MACD反向扩张根数()
{
   int n = MACD反向扩张连续根数;

   if(n < 1)
      n = 1;

   if(n > 10)
      n = 10;

   return n;
}

bool 获取MACD柱体数组_MT5(double &hist[], int count)
{
   double dif[];
   ArraySetAsSeries(hist, true);
   ArraySetAsSeries(dif, true);

   int copied = MACD(hist,
                     dif,
                     count,
                     Symbol(),
                     macd时间周期,
                     快速EMA,
                     慢速EMA,
                     MACDSMA,
                     PRICE_CLOSE);

   if(copied <= 0)
      return false;

   if(ArraySize(hist) < count)
      return false;

   ArraySetAsSeries(hist, true);
   return true;
}

bool 多单未到止盈目标_MT5()
{
   if(danshu(Symbol(), POSITION_TYPE_BUY, magic) <= 0)
      return false;

   int tpPoints = 顺势止盈点数;

   if(逆势多单() > 0)
      tpPoints = 逆势止盈点数;

   if(tpPoints <= 0)
      return false;

   double target = 多成本() + tpPoints * Point();
   double bid = SymbolInfoDouble(Symbol(), SYMBOL_BID);

   return (bid < target);
}

bool 空单未到止盈目标_MT5()
{
   if(danshu(Symbol(), POSITION_TYPE_SELL, magic) <= 0)
      return false;

   int tpPoints = 顺势止盈点数;

   if(逆势空单() > 0)
      tpPoints = 逆势止盈点数;

   if(tpPoints <= 0)
      return false;

   double target = 空成本() - tpPoints * Point();
   double ask = SymbolInfoDouble(Symbol(), SYMBOL_ASK);

   return (ask > target);
}

bool MACD多单反转提前平仓信号_MT5()
{
   int n = 获取MACD反向扩张根数();

   double hist[];
   if(!获取MACD柱体数组_MT5(hist, n + 2))
      return false;

   // 多单平仓：要求柱体由非负转负。
   if(hist[n + 1] < 0.0)
      return false;

   if(hist[n] >= 0.0)
      return false;

   // 最近 n 根负柱连续扩大：越靠近当前，柱体数值越小。
   for(int shift = n - 1; shift >= 1; shift--)
   {
      double 当前柱体 = hist[shift];
      double 前一根柱体 = hist[shift + 1];

      if(当前柱体 >= 0.0)
         return false;

      if(当前柱体 >= 前一根柱体)
         return false;
   }

   return true;
}

bool MACD空单反转提前平仓信号_MT5()
{
   int n = 获取MACD反向扩张根数();

   double hist[];
   if(!获取MACD柱体数组_MT5(hist, n + 2))
      return false;

   // 空单平仓：要求柱体由非正转正。
   if(hist[n + 1] > 0.0)
      return false;

   if(hist[n] <= 0.0)
      return false;

   // 最近 n 根正柱连续扩大：越靠近当前，柱体数值越大。
   for(int shift = n - 1; shift >= 1; shift--)
   {
      double 当前柱体 = hist[shift];
      double 前一根柱体 = hist[shift + 1];

      if(当前柱体 <= 0.0)
         return false;

      if(当前柱体 <= 前一根柱体)
         return false;
   }

   return true;
}

void 检查MACD反转提前平仓_MT5()
{
   if(!MACD反转提前平仓开关)
      return;

   datetime 当前MACD已完成K线时间 = iTime(Symbol(), macd时间周期, 1);
   if(当前MACD已完成K线时间 <= 0)
      return;

   int n = 获取MACD反向扩张根数();
   int 当前多单数 = danshu(Symbol(), POSITION_TYPE_BUY, magic);
   int 当前空单数 = danshu(Symbol(), POSITION_TYPE_SELL, magic);

   // ================= 多单提前平仓 =================
   if(当前多单数 > 0 &&
      当前多单数 >= 大于几单 &&
      !平仓锁_多 &&
      多单未到止盈目标_MT5() &&
      MACD多单反转提前平仓信号_MT5())
   {
      if(MACD反转提前平仓_上次触发K线时间_多 != 当前MACD已完成K线时间)
      {
         MACD反转提前平仓_上次触发K线时间_多 = 当前MACD已完成K线时间;

         if(MACD反转平仓打印日志)
         {
            Print("触发MACD反转提前平多：连续根数=", n,
                  " 多单数=", 当前多单数,
                  " 大于几单=", 大于几单,
                  " Bid=", DoubleToString(SymbolInfoDouble(Symbol(), SYMBOL_BID), Digits()),
                  " 多成本=", DoubleToString(多成本(), Digits()));
         }

         请求平多并锁定();
         return;
      }
   }

   // ================= 空单提前平仓 =================
   if(当前空单数 > 0 &&
      当前空单数 >= 大于几单 &&
      !平仓锁_空 &&
      空单未到止盈目标_MT5() &&
      MACD空单反转提前平仓信号_MT5())
   {
      if(MACD反转提前平仓_上次触发K线时间_空 != 当前MACD已完成K线时间)
      {
         MACD反转提前平仓_上次触发K线时间_空 = 当前MACD已完成K线时间;

         if(MACD反转平仓打印日志)
         {
            Print("触发MACD反转提前平空：连续根数=", n,
                  " 空单数=", 当前空单数,
                  " 大于几单=", 大于几单,
                  " Ask=", DoubleToString(SymbolInfoDouble(Symbol(), SYMBOL_ASK), Digits()),
                  " 空成本=", DoubleToString(空成本(), Digits()));
         }

         请求平空并锁定();
         return;
      }
   }
}


double Get顺势间距()
   {
    double atr[1];

    // 获取 ATR 值
    if(CopyBuffer(atrHandle_顺势, 0, 1, 1, atr) <= 0)
        return 顺势固定间距点数;   // ATR无数据 → 返回固定间距

    double atrPoints = atr[0] / Point();   // ATR点数
    double 动态间距 = atrPoints * 顺势ATR系数;

    // 取固定间距与ATR动态间距的最小值
    double 最终顺势间距 = MathMin(顺势固定间距点数, 动态间距);

    // 防止间距过小，加入最小间距保护
    最终顺势间距 = MathMax(最终顺势间距, 顺势最小间距点数);

    return 最终顺势间距;
   }

double Get逆势间距()
   {
   double atr[1];
   if(CopyBuffer(atrHandle_逆势, 0, 1, 1, atr) <= 0)
      return 逆势最小间距点数;

   double 点数 = atr[0] / Point();
   double 动态值 = 点数 * 逆势ATR系数;

   return MathMax(动态值, 逆势最小间距点数);
   }

struct 交易失败退避记录
{
   ulong ticket;
   int action;
   datetime retry_after;
};

交易失败退避记录 交易失败退避表[];

bool 交易请求允许重试(ulong ticket, int action)
{
   datetime now=TimeCurrent();
   for(int i=ArraySize(交易失败退避表)-1;i>=0;i--)
      if(交易失败退避表[i].ticket==ticket && 交易失败退避表[i].action==action)
         return(now>=交易失败退避表[i].retry_after);
   return true;
}

void 交易请求记录失败(ulong ticket, int action, int cooldown_seconds)
{
   datetime retry_after=TimeCurrent()+cooldown_seconds;
   for(int i=ArraySize(交易失败退避表)-1;i>=0;i--)
      if(交易失败退避表[i].ticket==ticket && 交易失败退避表[i].action==action)
        {
         交易失败退避表[i].retry_after=retry_after;
         return;
        }
   int size=ArraySize(交易失败退避表);
   ArrayResize(交易失败退避表,size+1);
   交易失败退避表[size].ticket=ticket;
   交易失败退避表[size].action=action;
   交易失败退避表[size].retry_after=retry_after;
}

void 交易请求清除退避(ulong ticket, int action)
{
   for(int i=ArraySize(交易失败退避表)-1;i>=0;i--)
      if(交易失败退避表[i].ticket==ticket && 交易失败退避表[i].action==action)
        {
         int last=ArraySize(交易失败退避表)-1;
         if(i!=last)
            交易失败退避表[i]=交易失败退避表[last];
         ArrayResize(交易失败退避表,last);
         return;
        }
}

bool 删除挂单票据_MT5(ulong ticket)
{
   // 请求前重新选择；订单已消失时视为删除成功。
   if(ticket==0 || !OrderSelect(ticket))
      return true;
   ENUM_ORDER_TYPE type=(ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
   if(!Campaign是否为挂单类型(type))
      return true;
   if(!交易请求允许重试(ticket,(int)TRADE_ACTION_REMOVE))
      return false;

   MqlTradeRequest request = {};
   MqlTradeResult  result  = {};

   request.action = TRADE_ACTION_REMOVE;
   request.order  = ticket;

   ResetLastError();
   bool sent=OrderSend(request, result);
   if(!sent || (result.retcode!=TRADE_RETCODE_DONE && result.retcode!=TRADE_RETCODE_PLACED))
   {
      交易请求记录失败(ticket,(int)TRADE_ACTION_REMOVE,30);
      Print("删除挂单失败 ticket=",ticket,
            " type=",EnumToString(type),
            " retcode=",result.retcode,
            " err=",GetLastError(),
            "；30秒内不重复提交");
      return false;
   }

   交易请求清除退避(ticket,(int)TRADE_ACTION_REMOVE);
   return true;
}

int 多向挂单数_MT5()
{
   int cnt = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;

      if(OrderGetString(ORDER_SYMBOL) != Symbol()) continue;
      if((long)OrderGetInteger(ORDER_MAGIC) != magic) continue;

      ENUM_ORDER_TYPE type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
      if(type == ORDER_TYPE_BUY_STOP || type == ORDER_TYPE_BUY_LIMIT || type == ORDER_TYPE_BUY_STOP_LIMIT)
         cnt++;
   }
   return cnt;
}

int 空向挂单数_MT5()
{
   int cnt = 0;
   for(int i = OrdersTotal() - 1; i >= 0; i--)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;

      if(OrderGetString(ORDER_SYMBOL) != Symbol()) continue;
      if((long)OrderGetInteger(ORDER_MAGIC) != magic) continue;

      ENUM_ORDER_TYPE type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
      if(type == ORDER_TYPE_SELL_STOP || type == ORDER_TYPE_SELL_LIMIT || type == ORDER_TYPE_SELL_STOP_LIMIT)
         cnt++;
   }
   return cnt;
}

void 删除多向挂单_MT5()
{
   for(int i = OrdersTotal() - 1; i >= 0; i--)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;

      if(OrderGetString(ORDER_SYMBOL) != Symbol()) continue;
      if((long)OrderGetInteger(ORDER_MAGIC) != magic) continue;

      ENUM_ORDER_TYPE type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
      if(type == ORDER_TYPE_BUY_STOP || type == ORDER_TYPE_BUY_LIMIT || type == ORDER_TYPE_BUY_STOP_LIMIT)
         删除挂单票据_MT5(ticket);
   }
}

void 删除空向挂单_MT5()
{
   for(int i = OrdersTotal() - 1; i >= 0; i--)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket == 0) continue;

      if(OrderGetString(ORDER_SYMBOL) != Symbol()) continue;
      if((long)OrderGetInteger(ORDER_MAGIC) != magic) continue;

      ENUM_ORDER_TYPE type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
      if(type == ORDER_TYPE_SELL_STOP || type == ORDER_TYPE_SELL_LIMIT || type == ORDER_TYPE_SELL_STOP_LIMIT)
         删除挂单票据_MT5(ticket);
   }
}

void 启动多方向平仓锁()
{
   平仓锁_多 = true;
   平仓锁到期_多 = TimeCurrent() + 平仓补检查秒;
}

void 启动空方向平仓锁()
{
   平仓锁_空 = true;
   平仓锁到期_空 = TimeCurrent() + 平仓补检查秒;
}

void 请求平多并锁定()
{
   启动多方向平仓锁();
   平多();
   删除多向挂单_MT5();
}

void 请求平空并锁定()
{
   启动空方向平仓锁();
   平空();
   删除空向挂单_MT5();
}

void 请求双向平仓并锁定()
{
   启动多方向平仓锁();
   启动空方向平仓锁();
   平多();
   平空();
   删除多向挂单_MT5();
   删除空向挂单_MT5();
}

void 刷新平仓锁触发()
{
   int 当前多持仓 = danshu(Symbol(), POSITION_TYPE_BUY, magic);
   int 当前空持仓 = danshu(Symbol(), POSITION_TYPE_SELL, magic);

   // 捕捉“刚刚整组平仓完成”的瞬间，包括止盈触发后自然平仓
   if(上次多持仓数 > 0 && 当前多持仓 == 0)
      启动多方向平仓锁();

   if(上次空持仓数 > 0 && 当前空持仓 == 0)
      启动空方向平仓锁();

   上次多持仓数 = 当前多持仓;
   上次空持仓数 = 当前空持仓;
}

bool 处理多方向补平仓()
{
   if(!平仓锁_多)
      return false;

   int 多持仓 = danshu(Symbol(), POSITION_TYPE_BUY, magic);
   int 多挂单 = 多向挂单数_MT5();

   if(多持仓 > 0 || 多挂单 > 0)
   {
      平多();
      删除多向挂单_MT5();
      平仓锁到期_多 = TimeCurrent() + 平仓补检查秒;
      return true;
   }

   if(TimeCurrent() < 平仓锁到期_多)
      return true;

   平仓锁_多 = false;
   return false;
}

bool 处理空方向补平仓()
{
   if(!平仓锁_空)
      return false;

   int 空持仓 = danshu(Symbol(), POSITION_TYPE_SELL, magic);
   int 空挂单 = 空向挂单数_MT5();

   if(空持仓 > 0 || 空挂单 > 0)
   {
      平空();
      删除空向挂单_MT5();
      平仓锁到期_空 = TimeCurrent() + 平仓补检查秒;
      return true;
   }

   if(TimeCurrent() < 平仓锁到期_空)
      return true;

   平仓锁_空 = false;
   return false;
}   
   
void OnTimer()
{
   // 先刷新“是否已经进入平仓过程”
   刷新平仓锁触发();

   // 锁期间优先补平仓，且禁止继续执行后面的开仓/加仓/挂单逻辑
   bool 正在补平仓 = false;
   if(处理多方向补平仓()) 正在补平仓 = true;
   if(处理空方向补平仓()) 正在补平仓 = true;

   if(正在补平仓)
      return;

   // 账户回撤保护优先于Campaign；暂停时既有持仓仍继续原管理，全平时进入原补平仓锁。
   if(账户风控维护())
      return;

   // Campaign风控只阻断新风险；不会阻断后续既有持仓管理逻辑。
   Campaign前置维护();
   if(Campaign处理方向切换())
      return;
  
  if(空单挂单函数(Symbol(),magic)>0&& danshu(Symbol(),POSITION_TYPE_SELL,magic)>0&& !平仓锁_空)
     { 
      if(SymbolInfoDouble(Symbol(),SYMBOL_BID)-NormalizeDouble(挂空价格(),Digits())>=(Get逆势间距()) * Point())
        {
     
         guamodify(Symbol(),ORDER_TYPE_SELL_STOP,SymbolInfoDouble(Symbol(),SYMBOL_BID)-(挂单回调点数) * Point(),-1,0,-1);
        }
     }


   if(多单挂单函数(Symbol(),magic)>0&& danshu(Symbol(),POSITION_TYPE_BUY,magic)>0&& !平仓锁_多)

     {
      if(NormalizeDouble(挂多价格(),Digits())-SymbolInfoDouble(Symbol(),SYMBOL_ASK)>=(Get逆势间距()) * Point())
        {

         //修改sell(NormalizeDouble(Bid,Digits)-(挂单回调点数) * MarketInfo(Symbol(),11));

        
            
        {
         //空止盈点数=小于几层止盈点数;
        }
         guamodify(Symbol(),ORDER_TYPE_BUY_STOP,SymbolInfoDouble(Symbol(),SYMBOL_ASK)+(挂单回调点数) * Point(),-1,0,-1);


        }

     }












//Print("GetRSIMultiTimeframe"+GetRSIMultiTimeframe(RSI时间周期,1));

double rsi值=GetRSIMultiTimeframe(RSI时间周期,1);



    if(danshu(Symbol(),POSITION_TYPE_SELL,magic)>0&&顺势止盈点数>0 &&逆势空单()==0)
  
  {
       修改空单1(Symbol(),POSITION_TYPE_SELL,0,空成本()-顺势止盈点数*Point(),magic);
  }
  
      if(danshu(Symbol(),POSITION_TYPE_SELL,magic)>0&&逆势止盈点数>0 &&逆势空单()>0)
  
  
  {
       修改空单1(Symbol(),POSITION_TYPE_SELL,0,空成本()-逆势止盈点数*Point(),magic);
  }
      if(danshu(Symbol(),POSITION_TYPE_BUY,magic)>0&&顺势止盈点数>0 &&逆势多单()==0)
  
  
  {
       修改多单1(Symbol(),POSITION_TYPE_BUY,0,多成本()+顺势止盈点数*Point(),magic);
  }
      if(danshu(Symbol(),POSITION_TYPE_BUY,magic)>0&&逆势止盈点数>0 &&逆势多单()>0)

  {
       修改多单1(Symbol(),POSITION_TYPE_BUY,0,多成本()+逆势止盈点数*Point(),magic);
  }

   检查MACD反转提前平仓_MT5();

   if(平仓锁_多 || 平仓锁_空)
      return;
  
  
  
  
  
  
  
  
  
  
  
  
  
  
  

  
  
  
  
  
  
  
  
  
  
  
  
//Print("222()"+空单手数());
//Print("顺势多单个数"+顺势多单());Print("逆势多单个数"+逆势多单());Print("首单多单价格"+首单多价格()); 
//Print("逆势空单个数"+逆势空单());Print("顺势空单个数"+顺势空单());
      double m30bandsup[],m30bandslow[],m30bandsmid[];
   int macd主数据1 = MACD(m30bandsup,m30bandsmid,4,Symbol(),macd时间周期,快速EMA,慢速EMA,MACDSMA,PRICE_CLOSE);
   double xiaom30bandsup[],xiaom30bandslow[],xiaom30bandsmid[];
   int macd主数据2 = MACD(xiaom30bandsup,xiaom30bandsmid,4,Symbol(),macd时间周期,快速EMA,慢速EMA,MACDSMA,PRICE_CLOSE);

   bool MACD主流程数据可用 = (macd主数据1 >= 4 && macd主数据2 >= 4 &&
                         ArraySize(m30bandsup) >= 4 &&
                         ArraySize(m30bandsmid) >= 4 &&
                         ArraySize(xiaom30bandsup) >= 4 &&
                         ArraySize(xiaom30bandsmid) >= 4);

   if(!MACD主流程数据可用)
   {
      datetime now = TimeCurrent();
      if(now <= 0)
         now = TimeLocal();

      if(now - 上次MACD数据不足日志时间 >= 30)
      {
         上次MACD数据不足日志时间 = now;
         Print("MACD主流程数据不足，EA保持加载但本轮MACD信号按0处理，避免数组越界。macd主数据1=",
               macd主数据1, " macd主数据2=", macd主数据2,
               " size0=", ArraySize(m30bandsup),
               " size1=", ArraySize(xiaom30bandsup));
      }

      填充空MACD数组(m30bandsup, 4);
      填充空MACD数组(m30bandsmid, 4);
      填充空MACD数组(xiaom30bandsup, 4);
      填充空MACD数组(xiaom30bandsmid, 4);
   }
   
   //Print("柱子"+NormalizeDouble(m30bandsup[0],3));
   double 大=m30bandsup[0];  double 小=xiaom30bandsup[0];
   
   
   
   double 柱子=m30bandsup[0];  double 柱子1=m30bandsup[0+1];
   // Print("2柱子"+NormalizeDouble(xiaom30bandsmid[0],3));
   
   
   
   
   
   //Print("GetMAOtherTimeframe"+GetMAOtherTimeframe(PERIOD_CURRENT,14,0));
   
   
   
   double 开仓趋势线值=0.0,方向趋势线值=0.0,平仓趋势线值=0.0;
   double 空头开仓趋势线值=0.0,空头方向趋势线值=0.0,空头平仓趋势线值=0.0;
   int 开仓趋势方向=0,方向趋势方向=0,平仓趋势方向=0;
   int 空头开仓趋势方向=0,空头方向趋势方向=0,空头平仓趋势方向=0;
   bool 开仓趋势可用=GetSuperTrendState(superTrendHandle_开仓,1,开仓趋势线值,开仓趋势方向);
   bool 方向趋势可用=GetSuperTrendState(superTrendHandle_方向,1,方向趋势线值,方向趋势方向);
   bool 平仓趋势可用=GetSuperTrendState(superTrendHandle_平仓,1,平仓趋势线值,平仓趋势方向);
   bool 空头开仓趋势可用=GetSuperTrendState(superTrendHandle_空头开仓,1,空头开仓趋势线值,空头开仓趋势方向);
   bool 空头方向趋势可用=GetSuperTrendState(superTrendHandle_空头方向,1,空头方向趋势线值,空头方向趋势方向);
   bool 空头平仓趋势可用=GetSuperTrendState(superTrendHandle_空头平仓,1,空头平仓趋势线值,空头平仓趋势方向);
   if(!开仓趋势可用 || !方向趋势可用 || !空头开仓趋势可用 || !空头方向趋势可用 ||
      (趋势平仓开关 && (!平仓趋势可用 || !空头平仓趋势可用)))
      return;


//Print("逆势空单()"+逆势空单());Print("逆势多单()"+逆势多单());




   double 总=多单利润2()+空单利润2();
   
   
   
     
   
if(总 < -整体亏损金额多少暂停EA && 整体亏损金额多少暂停EA > 0)
{
   if(整体亏损金额暂停EA开关)
   {
      ObjectSetInteger(0,"挂单",OBJPROP_STATE,1);
   }

   请求双向平仓并锁定();
   return;
}
   
   
   
   
   
   
   
   
   if(资金管理开关)
     {

     if(总 < -整体亏损多少金额平仓 && 整体亏损多少金额平仓 > 0)
   {
   if(止损暂停EA开关)
   {
      ObjectSetInteger(0,"挂单",OBJPROP_STATE,1);
   }

   请求双向平仓并锁定();
   Alert(Symbol()+"整体亏损平仓");
   return;
   }

      if(总 > 整体盈利多少金额平仓 && 整体盈利多少金额平仓 > 0)
   {
   请求双向平仓并锁定();
   return;
   }


     }



if(整体移动止损开关)

{

 

if(danshu(Symbol(),POSITION_TYPE_BUY,magic)>=大于几单&&顺势整体移动止损启动点>0&&逆势多单()==0&&SymbolInfoDouble(Symbol(),SYMBOL_BID)-多成本()>=顺势整体移动止损启动点*Point()  )
 {
 Print("多单启动");
   double 移动多单1=SymbolInfoDouble(Symbol(),SYMBOL_BID)-Point()*顺势整体移动止损回调点 ;   
 
 修多(Symbol(),移动多单1,magic);
 
 }
 
 if(danshu(Symbol(),POSITION_TYPE_BUY,magic)>=大于几单&&逆势整体移动止损启动点>0&&逆势多单()>0&&SymbolInfoDouble(Symbol(),SYMBOL_BID)-多成本()>=逆势整体移动止损启动点*Point()  )
 {
 Print("多单启动");
   double 移动多单1=SymbolInfoDouble(Symbol(),SYMBOL_BID)-Point()*逆势整体移动止损回调点 ;   
 
 修多(Symbol(),移动多单1,magic);
 
 }
 
 
 
 
 
 
 
 
 
 
 
     if(danshu(Symbol(),POSITION_TYPE_SELL,magic)>=大于几单&&顺势整体移动止损启动点>0&&逆势空单()==0) 
 
 {
 if( 空成本()-SymbolInfoDouble(Symbol(),SYMBOL_ASK)>=顺势整体移动止损启动点*Point()  )
 {
 
   double 移动多单1=SymbolInfoDouble(Symbol(),SYMBOL_ASK)+Point()*顺势整体移动止损回调点;  
 
 修空(Symbol(),移动多单1,magic);
 
 }
 
 }
 
   if(danshu(Symbol(),POSITION_TYPE_SELL,magic)>=大于几单&&逆势整体移动止损启动点>0&&逆势空单()>0) 
 
 {
 if( 空成本()-SymbolInfoDouble(Symbol(),SYMBOL_ASK)>=逆势整体移动止损启动点*Point()  )
 {
 
   double 移动多单1=SymbolInfoDouble(Symbol(),SYMBOL_ASK)+Point()*逆势整体移动止损回调点;  
 
 修空(Symbol(),移动多单1,magic);
 
 }
 
 }
 






}











   








   if(多单挂单函数(Symbol(),magic)==0)

     {
      // buygua(3380,Symbol(),0.2,0,0,"buygua",magic);
     }

   if(空单挂单函数(Symbol(),magic)==0)

     {
      //sellgua(3080,Symbol(),0.2,0,0,"sellgua",magic);
     }



     {
      double sellStopPrices[];
      GetSellStopPrices(sellStopPrices);

      // 打印所有找到的SellStop挂单价格
      for(int i = 0; i < ArraySize(sellStopPrices); i++)
        {
         //  Print("SellStop订单价格 #", i, ": ", sellStopPrices[i]);
        }
     }
//Print("GetLastCloseTime"+iBarShift(Symbol(),PERIOD_CURRENT,GetLastCloseTime(0))); 


   按钮("挂单","EA暂停","EA开始",20,70,80,25,CORNER_LEFT_UPPER,clrDarkBlue,clrWhite);

   按钮("首多","首多暂停","首多开始",120,70,80,25,CORNER_LEFT_UPPER,clrDarkBlue,clrWhite);
   
   
      按钮("首空","首空暂停","首空开始",220,70,80,25,CORNER_LEFT_UPPER,clrDarkBlue,clrWhite);
   
   
   

int 空单剩时间=TimeCurrent()-LastPositionOpenTime(Symbol(),1,magic);
int 多单剩时间=TimeCurrent()-LastPositionOpenTime(Symbol(),0,magic);









wenzi("多单利润","多单利润："+DoubleToString(多单利润2(),2),20,220,0,yanse,文字大小);

   wenzi("空单利润","空单利润："+DoubleToString(空单利润2(),2),20,260,0,yanse,文字大小);

   wenzi("总","总利润："+DoubleToString(总,2),20,300,0,yanse,文字大小);

   if(Campaign功能启用())
     {
      string Campaign状态文字="运行";
      if(Campaign等待安全启动) Campaign状态文字="等待安全启动";
      else if(Campaign方向切换中) Campaign状态文字="方向切换中";
      else if(Campaign已触发M) Campaign状态文字="M已触发-禁止新开仓";

      wenzi("Campaign状态","Campaign："+Campaign状态文字+
            " #"+IntegerToString((int)Campaign编号)+
            " 方向="+Campaign方向文字(Campaign方向),20,340,0,yanse,文字大小);
      wenzi("Campaign盈亏","R="+DoubleToString(Campaign已实现R,2)+
            " F="+DoubleToString(Campaign浮动F,2)+
            " N="+DoubleToString(Campaign动态净值N,2),20,380,0,yanse,文字大小);
      wenzi("Campaign回撤","FHigh="+DoubleToString(Campaign浮盈高水位,2)+
            " DD="+DoubleToString(Campaign当前回撤DD,2)+
            " M="+DoubleToString(Campaign最大回撤金额M,2),20,420,0,yanse,文字大小);
     }


   wenzi("逆势空单","逆势空单："+逆势空单(),220,220,0,yanse,文字大小);

   wenzi("顺势空单","顺势空单："+顺势空单(),220,260,0,yanse,文字大小);   




   wenzi("逆势多单","逆势多单："+逆势多单(),440,220,0,yanse,文字大小);

   wenzi("顺势多单","顺势多单："+顺势多单(),440,260,0,yanse,文字大小);




   int buydanshu=danshu(Symbol(),POSITION_TYPE_BUY,magic);
   int selldanshu=danshu(Symbol(),POSITION_TYPE_SELL,magic);
   if(buydanshu==0)
     {
      aaa=0;;
      多运行=0;
     }
   if(selldanshu==0)
     {
      bbb=0;
      空运行=0;
     }
   double dopenprice,dopenlots,dopensl,dopentp;
   datetime dopentime;
   int 最近多单=zuijindan(Symbol(),POSITION_TYPE_BUY,dopenprice,dopentime,dopenlots,dopensl,dopentp,magic);
// jy.modifysltp(Symbol(),POSITION_TYPE_BUY,-1,opentp);


// Print("空单手数()"+空单手数());

// Print("多单手数()"+dopenlots);
   int buydanshu1=danshu(Symbol(),POSITION_TYPE_BUY,magic);
   int selldanshu1=danshu(Symbol(),POSITION_TYPE_SELL,magic);
   if(buydanshu1==0)
     {
      aaa=0;
     }
   if(selldanshu1==0)
     {
      bbb=0;
     }
   double osa[];

   if(多运行==1)
     {
      平多();
     }
   if(空运行==1)
     {
      平空();
     }

if(danshu(Symbol(),POSITION_TYPE_SELL,magic)==0){删除挂单函数(ORDER_TYPE_SELL_STOP,magic); }

if(danshu(Symbol(),POSITION_TYPE_BUY,magic)==0){删除挂单函数(ORDER_TYPE_BUY_STOP,magic); }

Debug首单多();
Debug首单空();

double 柱体  = m30bandsup[1];            // MACD柱体[1]
double 柱体2 = m30bandsup[2];            // MACD柱体[2]

double 线  = xiaom30bandsmid[1];         // DIF[1]
double 线2 = xiaom30bandsmid[2];         // DIF[2]

// MACD柱体 = 2 * (DIF - DEA)
// 调试时反推 DEA，交易判断仍以 柱体 + DIF 为准
double DEA  = 线  - 柱体  / 2.0;
double DEA2 = 线2 - 柱体2 / 2.0;

if(趋势平仓开关)
{
   // 使用与首单相同的自定义MACD柱体
   // 柱体2 = 上一根已完成K线之前一根 [2]
   // 柱体  = 上一根已完成K线 [1]

    bool MACD多转空 = (柱体 < 0.0);
    bool MACD空转多 = (柱体 > 0.0);

   // 平空：价格位于SuperTrend线上方 + MACD柱体为正
if(iClose(Symbol(), 空头趋势平仓时间周期, 1) - 空头平仓趋势线值 >= 均线之上多少点平空单 * Point()
   && 空头平仓趋势方向 > 0
   && 逆势空单() > 逆势单大于几单启动
   && MACD空转多)
{
   请求平空并锁定();
   return;
}

if(平仓趋势线值 - iClose(Symbol(), 趋势平仓时间周期, 1) >= 均线之下多少点平多单 * Point()
   && 平仓趋势方向 < 0
   && 逆势多单() > 逆势单大于几单启动
   && MACD多转空)
{
   请求平多并锁定();
   return;
}

}

 int 多单状态,空单状态;
 
 
if (rsi值 > 高阈值 && 柱体 < 柱体2){多单状态=1;}else {多单状态=0;}

if (rsi值 < 低阈值 && 柱体 > 柱体2){空单状态=1;}else {空单状态=0;}

//Print("均线方向[0]"+均线方向[0]);Print("iClose(0,均线时间,1)"+iClose(Symbol(),0,1));Print("方向"+方向[1]);
//-------------------------------------------
// BUY 首单开仓条件
//-------------------------------------------
if(
   iClose(Symbol(),趋势开仓时间周期,1) - 开仓趋势线值 >= 均线之上多少点下多单 * Point() &&
   danshu(Symbol(), POSITION_TYPE_BUY, magic) == 0 &&
   (做单选择 == 0 || 做单选择 == 2) &&
   ObjectGetInteger(0,"挂单",OBJPROP_STATE) == 0 &&
   多运行 == 0 &&
   !平仓锁_多 &&
   柱体 > 0 &&
   线 > 0 &&
   开仓趋势方向 > 0 &&
   方向趋势方向 > 0 &&
   ObjectGetInteger(0,"首多",OBJPROP_STATE) == 0 &&
   (GetLastCloseTime(magic) == 0 || iBarShift(Symbol(), PERIOD_CURRENT, GetLastCloseTime(magic)) > 0) &&   // 冷却机制
   多单状态 == 0 &&
   danshu(Symbol(), POSITION_TYPE_BUY, magic) == 0
)
{
   buyplus(Symbol(), NormalizeDouble(首单下单手数 * 下单系数, 2), 0, 首单止盈点数, 注释, magic);
}


//-------------------------------------------
// SELL 首单开仓条件
//-------------------------------------------
if(
   空头开仓趋势线值 - iClose(Symbol(),空头趋势开仓时间周期,1) >= 均线之下多少点下空单 * Point() &&
   danshu(Symbol(), POSITION_TYPE_SELL, magic) == 0 &&
   (做单选择 == 1 || 做单选择 == 2) &&
   ObjectGetInteger(0,"挂单",OBJPROP_STATE) == 0 &&
   空运行 == 0 &&
   !平仓锁_空 &&
   柱体 < 0 &&
   线 < 0 &&
   空头开仓趋势方向 < 0 &&
   空头方向趋势方向 < 0 &&
   ObjectGetInteger(0,"首空",OBJPROP_STATE) == 0 &&
   (GetLastCloseTime(magic) == 0 || iBarShift(Symbol(), PERIOD_CURRENT, GetLastCloseTime(magic)) > 0) &&  // 冷却机制
   空单状态 == 0 
)
{
   sellplus(Symbol(), NormalizeDouble(首单下单手数 * 下单系数, 2), 0, 首单止盈点数, 注释, magic);
}

   aaa++;
   bbb++;
 
 
 
 double 空单逆势间距=Get逆势间距();
 
 
 
 
   if((ObjectGetInteger(0,"挂单",OBJPROP_STATE)==0)
   && 空运行==0
   && !平仓锁_空
   && SymbolInfoInteger(_Symbol, SYMBOL_SPREAD)<点差大于多少不执行
   && 逆势空单()<逆势空单个数
   && 逆势开关)

     { 
      if(SymbolInfoDouble(Symbol(),SYMBOL_BID)-空单最高价格()>=(空单逆势间距) *Point()&&
      danshu(Symbol(),POSITION_TYPE_SELL,magic)>0&&空单最高价格()>0)


        {
       
         double 空单下单量;
         if(逆势空单()==1-1)
            空单下单量=逆势第1单手数;
         if(逆势空单()==2-1)
            空单下单量=逆势第2单手数;
         if(逆势空单()==3-1)
            空单下单量=逆势第3单手数;
         if(逆势空单()==4-1)
            空单下单量=逆势第4单手数;

         if(逆势空单()==5-1)
            空单下单量=逆势第5单手数;

         if(逆势空单()==6-1)
            空单下单量=逆势第6单手数;

         if(逆势空单()==7-1)
            空单下单量=逆势第7单手数;
         if(逆势空单()==8-1)
            空单下单量=逆势第8单手数;
         if(逆势空单()==9-1)
            空单下单量=逆势第9单手数;

         if(逆势空单()==10-1)
            空单下单量=逆势第10单手数;

         if(逆势空单()==11-1)
            空单下单量=逆势第11单手数;

         if(逆势空单()==12-1)
            空单下单量=逆势第12单手数;

         if(逆势空单()==13-1)
            空单下单量=逆势第13单手数;

         if(逆势空单()==14-1)
            空单下单量=逆势第14单手数;

         if(逆势空单()==15-1)
            空单下单量=逆势第15单手数;
         if(逆势空单()==16-1)
            空单下单量=逆势第16单手数;

         if(逆势空单()==17-1)
            空单下单量=逆势第17单手数;
         if(逆势空单()==18-1)
            空单下单量=逆势第18单手数;

         if(逆势空单()==19-1)
            空单下单量=逆势第19单手数;

         if(逆势空单()==20-1)
            空单下单量=逆势第20单手数;


         if(逆势空单()==21-1)
            空单下单量=逆势第21单手数;

         if(逆势空单()==22-1)
            空单下单量=逆势第22单手数;

         if(逆势空单()==23-1)
            空单下单量=逆势第23单手数;

         if(逆势空单()==24-1)
            空单下单量=逆势第24单手数;

         if(逆势空单()==25-1)
            空单下单量=逆势第25单手数;

         if(逆势空单()==26-1)
            空单下单量=逆势第26单手数;

         if(逆势空单()==27-1)
            空单下单量=逆势第27单手数;

         if(逆势空单()==28-1)
            空单下单量=逆势第28单手数;

         if(逆势空单()==29-1)
            空单下单量=逆势第29单手数;
         if(逆势空单()==30-1)
            空单下单量=逆势第30单手数;
         if(逆势空单()==31-1)
            空单下单量=逆势第31单手数;
               if(逆势空单()==32-1)
            空单下单量=逆势第32单手数;
               if(逆势空单()==33-1)
            空单下单量=逆势第33单手数;
            
               if(逆势空单()==34-1)
            空单下单量=逆势第34单手数;
               if(逆势空单()==35-1)
            空单下单量=逆势第35单手数;
               if(逆势空单()==36-1)
            空单下单量=逆势第36单手数;
               if(逆势空单()==37-1)
            空单下单量=逆势第37单手数;
            
               if(逆势空单()==38-1)
            空单下单量=逆势第38单手数;
            
                   
               if(逆势空单()==39-1)
            空单下单量=逆势第39单手数;
                   
               if(逆势空单()==40-1)
            空单下单量=逆势第40单手数;
                   
               if(逆势空单()==41-1)
            空单下单量=逆势第41单手数;
                   
               if(逆势空单()==42-1)
            空单下单量=逆势第42单手数;
                   
               if(逆势空单()==43-1)
            空单下单量=逆势第43单手数;
            
                   
               if(逆势空单()==44-1)
            空单下单量=逆势第44单手数;
            
                   
               if(逆势空单()==45-1)
            空单下单量=逆势第45单手数;
            
                  
               if(逆势空单()==46-1)
            空单下单量=逆势第46单手数;
            
                  
               if(逆势空单()==47-1)
            空单下单量=逆势第47单手数;
            
                  
               if(逆势空单()==48-1)
            空单下单量=逆势第48单手数;
            
                  
               if(逆势空单()==49-1)
            空单下单量=逆势第49单手数;
            
                  
               if(逆势空单()==50-1)
            空单下单量=逆势第50单手数;
            
            
                  
               if(逆势空单()>50-1)
            空单下单量=逆势第50单以后手数;
 
 //if(sellplus(Symbol(),NormalizeDouble(空单下单量*下单系数,2),0,0,注释+"逆"+TimeCurrent(),magic)>0) {}
 if (空单挂单函数(Symbol(),magic)==0)
      {sellgua(SymbolInfoDouble(Symbol(),SYMBOL_BID)-挂单回调点数*Point(),Symbol(),NormalizeDouble(空单下单量*下单系数,2),0,0,"逆空挂单",magic);}

        }
     }
     
     
     
     
     double 多单逆势间距=Get逆势间距();

   if(ObjectGetInteger(0,"挂单",OBJPROP_STATE)==0
   && 逆势开关
   && !平仓锁_多
   && danshu(Symbol(),POSITION_TYPE_BUY,magic)>0
   && 多单最低价格()-SymbolInfoDouble(Symbol(),SYMBOL_ASK)>=多单逆势间距*Point()
   && 逆势多单()<逆势多单个数
   && 多运行==0)


     {
     



      double 多单下单量;
      if(逆势多单()==1-1)
         多单下单量=逆势第1单手数;
      if(逆势多单()==2-1)
         多单下单量=逆势第2单手数;
      if(逆势多单()==3-1)
         多单下单量=逆势第3单手数;
      if(逆势多单()==4-1)
         多单下单量=逆势第4单手数;

      if(逆势多单()==5-1)
         多单下单量=逆势第5单手数;

      if(逆势多单()==6-1)
         多单下单量=逆势第6单手数;

      if(逆势多单()==7-1)
         多单下单量=逆势第7单手数;
      if(逆势多单()==8-1)
         多单下单量=逆势第8单手数;
      if(逆势多单()==9-1)
         多单下单量=逆势第9单手数;

      if(逆势多单()==10-1)
         多单下单量=逆势第10单手数;

      if(逆势多单()==11-1)
         多单下单量=逆势第11单手数;

      if(逆势多单()==12)
         多单下单量=逆势第12单手数;

      if(逆势多单()==13-1)
         多单下单量=逆势第13单手数;

      if(逆势多单()==14-1)
         多单下单量=逆势第14单手数;

      if(逆势多单()==15-1)
         多单下单量=逆势第15单手数;
      if(逆势多单()==16-1)
         多单下单量=逆势第16单手数;

      if(逆势多单()==17-1)
         多单下单量=逆势第17单手数;
      if(逆势多单()==18-1)
         多单下单量=逆势第18单手数;

      if(逆势多单()==19-1)
         多单下单量=逆势第19单手数;

      if(逆势多单()==20-1)
         多单下单量=逆势第20单手数;


      if(逆势多单()==21-1)
         多单下单量=逆势第21单手数;

      if(逆势多单()==22-1)
         多单下单量=逆势第22单手数;

      if(逆势多单()==23-1)
         多单下单量=逆势第23单手数;

      if(逆势多单()==24-1)
         多单下单量=逆势第24单手数;

      if(逆势多单()==25-1)
         多单下单量=逆势第25单手数;

      if(逆势多单()==26-1)
         多单下单量=逆势第26单手数;

      if(逆势多单()==27-1)
         多单下单量=逆势第27单手数;

      if(逆势多单()==28-1)
         多单下单量=逆势第28单手数;

      if(逆势多单()==29-1)
         多单下单量=逆势第29单手数;
      if(逆势多单()==30-1)
         多单下单量=逆势第30单手数;

         if(逆势多单()==31-1)
            多单下单量=逆势第31单手数;
               if(逆势多单()==32-1)
            多单下单量=逆势第32单手数;
               if(逆势多单()==33-1)
            多单下单量=逆势第33单手数;
            
               if(逆势多单()==34-1)
            多单下单量=逆势第34单手数;
               if(逆势多单()==35-1)
            多单下单量=逆势第35单手数;
               if(逆势多单()==36-1)
            多单下单量=逆势第36单手数;
               if(逆势多单()==37-1)
            多单下单量=逆势第37单手数;
            
               if(逆势多单()==38-1)
            多单下单量=逆势第38单手数;
            
                   
               if(逆势多单()==39-1)
            多单下单量=逆势第39单手数;
                   
               if(逆势多单()==40-1)
            多单下单量=逆势第40单手数;
                   
               if(逆势多单()==41-1)
            多单下单量=逆势第41单手数;
                   
               if(逆势多单()==42-1)
            多单下单量=逆势第42单手数;
                   
               if(逆势多单()==43-1)
            多单下单量=逆势第43单手数;
            
                   
               if(逆势多单()==44-1)
            多单下单量=逆势第44单手数;
            
                   
               if(逆势多单()==45-1)
            多单下单量=逆势第45单手数;
            
                  
               if(逆势多单()==46-1)
            多单下单量=逆势第46单手数;
            
                  
               if(逆势多单()==47-1)
            多单下单量=逆势第47单手数;
            
                  
               if(逆势多单()==48-1)
            多单下单量=逆势第48单手数;
            
                  
               if(逆势多单()==49-1)
            多单下单量=逆势第49单手数;
            
                  
               if(逆势多单()==50-1)
            多单下单量=逆势第50单手数;
            
            
                  
               if(逆势多单()>50-1)
            多单下单量=逆势第50单以后手数;
            
     if (多单挂单函数(Symbol(),magic)==0)         
 //if(buyplus(Symbol(),NormalizeDouble(多单下单量*下单系数,2),0,0,注释+"逆"+TimeCurrent(),magic)>0) {}
{buygua(SymbolInfoDouble(Symbol(),SYMBOL_ASK)+挂单回调点数*Point(),Symbol(),NormalizeDouble(多单下单量*下单系数,2),0,0,"多逆挂单",magic);}
     }




 if(顺势开关){         
              
   if(ObjectGetInteger(0,"挂单",OBJPROP_STATE)==0
   && 顺势开关
   && !平仓锁_多
   && danshu(Symbol(),POSITION_TYPE_BUY,magic)>0
   && (SymbolInfoDouble(Symbol(),SYMBOL_ASK)-多单最高价格())>=Get顺势间距()*Point()
   && 顺势多单()<顺势多单个数
   && Get顺势间距()>0
   && 多运行==0
)

  { 
     double 多单下单量;
      
      if(顺势多单()==0)
         {多单下单量=顺势第1单手数;}
      if(顺势多单()==1)
        { 多单下单量=顺势第2单手数;}
      if(顺势多单()==3-1)
        { 多单下单量=顺势第3单手数;}
      if(顺势多单()==4-1)
         多单下单量=顺势第4单手数;

      if(顺势多单()==5-1)
         多单下单量=顺势第5单手数;

      if(顺势多单()==6-1)
         多单下单量=顺势第6单手数;

      if(顺势多单()==7-1)
         多单下单量=顺势第7单手数;
      if(顺势多单()==8-1)
         多单下单量=顺势第8单手数;
      if(顺势多单()==9-1)
         多单下单量=顺势第9单手数;

      if(顺势多单()==10-1)
         多单下单量=顺势第10单手数;

      if(顺势多单()==11-1)
         多单下单量=顺势第11单手数;

      if(顺势多单()==12-1)
         多单下单量=顺势第12单手数;

      if(顺势多单()==13-1)
         多单下单量=顺势第13单手数;

      if(顺势多单()==14-1)
         多单下单量=顺势第14单手数;

      if(顺势多单()==15-1)
         多单下单量=顺势第15单手数;
      if(顺势多单()==16-1)
         多单下单量=顺势第16单手数;

      if(顺势多单()==17-1)
         多单下单量=顺势第17单手数;
      if(顺势多单()==18-1)
         多单下单量=顺势第18单手数;

      if(顺势多单()==19-1)
         多单下单量=顺势第19单手数;

      if(顺势多单()==20-1)
         多单下单量=顺势第20单手数;


      if(顺势多单()==21-1)
         多单下单量=顺势第21单手数;

      if(顺势多单()==22-1)
         多单下单量=顺势第22单手数;

      if(顺势多单()==23-1)
         多单下单量=顺势第23单手数;

      if(顺势多单()==24-1)
         多单下单量=顺势第24单手数;

      if(顺势多单()==25-1)
         多单下单量=顺势第25单手数;

      if(顺势多单()==26-1)
         多单下单量=顺势第26单手数;

      if(顺势多单()==27-1)
         多单下单量=顺势第27单手数;

      if(顺势多单()==28-1)
         多单下单量=顺势第28单手数;

      if(顺势多单()==29-1)
         多单下单量=顺势第29单手数;
      if(顺势多单()==30-1)
         多单下单量=顺势第30单手数;

         if(顺势多单()==31-1)
            多单下单量=顺势第31单手数;
               if(顺势多单()==32-1)
            多单下单量=顺势第32单手数;
               if(顺势多单()==33-1)
            多单下单量=顺势第33单手数;
            
               if(顺势多单()==34-1)
            多单下单量=顺势第34单手数;
               if(顺势多单()==35-1)
            多单下单量=顺势第35单手数;
               if(顺势多单()==36-1)
            多单下单量=顺势第36单手数;
               if(顺势多单()==37-1)
            多单下单量=顺势第37单手数;
            
               if(顺势多单()==38-1)
            多单下单量=顺势第38单手数;
            
                   
               if(顺势多单()==39-1)
            多单下单量=顺势第39单手数;
                   
               if(顺势多单()==40-1)
            多单下单量=顺势第40单手数;
                   
               if(顺势多单()==41-1)
            多单下单量=顺势第41单手数;
                   
               if(顺势多单()==42-1)
            多单下单量=顺势第42单手数;
                   
               if(顺势多单()==43-1)
            多单下单量=顺势第43单手数;
            
                   
               if(顺势多单()==44-1)
            多单下单量=顺势第44单手数;
            
                   
               if(顺势多单()==45-1)
            多单下单量=顺势第45单手数;
            
                  
               if(顺势多单()==46-1)
            多单下单量=顺势第46单手数;
            
                  
               if(顺势多单()==47-1)
            多单下单量=顺势第47单手数;
            
                  
               if(顺势多单()==48-1)
            多单下单量=顺势第48单手数;
            
                  
               if(顺势多单()==49-1)
            多单下单量=顺势第49单手数;
            
                  
               if(顺势多单()==50-1)
            多单下单量=顺势第50单手数;
            
            
                  
               if(顺势多单()>50-1)
            多单下单量=顺势第50单以后手数;
  
  
      
  
   if(buyplus(Symbol(),NormalizeDouble(多单下单量*顺势手数系数*下单系数,2),0,0,注释+"顺"+TimeCurrent(),magic)>0) {}
  
  
  }
              
   if(ObjectGetInteger(0,"挂单",OBJPROP_STATE)==0
   && 顺势开关
   && !平仓锁_空
   && danshu(Symbol(),POSITION_TYPE_SELL,magic)>0
   && 空单最低价格()-SymbolInfoDouble(Symbol(),SYMBOL_BID)>=Get顺势间距()*Point()
   && 顺势空单()<顺势空单个数
   && Get顺势间距()>0
   && 空运行==0
   ){
 
   double 空单下单量;
      if(顺势空单()==1-1)
         空单下单量=顺势第1单手数;
      if(顺势空单()==2-1)
         空单下单量=顺势第2单手数;
      if(顺势空单()==3-1)
         空单下单量=顺势第3单手数;
      if(顺势空单()==4-1)
         空单下单量=顺势第4单手数;

      if(顺势空单()==5-1)
         空单下单量=顺势第5单手数;

      if(顺势空单()==6-1)
         空单下单量=顺势第6单手数;

      if(顺势空单()==7-1)
         空单下单量=顺势第7单手数;
      if(顺势空单()==8-1)
         空单下单量=顺势第8单手数;
      if(顺势空单()==9-1)
         空单下单量=顺势第9单手数;

      if(顺势空单()==10-1)
         空单下单量=顺势第10单手数;

      if(顺势空单()==11-1)
         空单下单量=顺势第11单手数;

      if(顺势空单()==12-1)
         空单下单量=顺势第12单手数;

      if(顺势空单()==13-1)
         空单下单量=顺势第13单手数;

      if(顺势空单()==14-1)
         空单下单量=顺势第14单手数;

      if(顺势空单()==15-1)
         空单下单量=顺势第15单手数;
      if(顺势空单()==16-1)
         空单下单量=顺势第16单手数;

      if(顺势空单()==17-1)
         空单下单量=顺势第17单手数;
      if(顺势空单()==18-1)
         空单下单量=顺势第18单手数;

      if(顺势空单()==19-1)
         空单下单量=顺势第19单手数;

      if(顺势空单()==20-1)
         空单下单量=顺势第20单手数;


      if(顺势空单()==21-1)
         空单下单量=顺势第21单手数;

      if(顺势空单()==22-1)
         空单下单量=顺势第22单手数;

      if(顺势空单()==23-1)
         空单下单量=顺势第23单手数;

      if(顺势空单()==24-1)
         空单下单量=顺势第24单手数;

      if(顺势空单()==25-1)
         空单下单量=顺势第25单手数;

      if(顺势空单()==26-1)
         空单下单量=顺势第26单手数;

      if(顺势空单()==27-1)
         空单下单量=顺势第27单手数;

      if(顺势空单()==28-1)
         空单下单量=顺势第28单手数;

      if(顺势空单()==29-1)
         空单下单量=顺势第29单手数;
      if(顺势空单()==30-1)
         空单下单量=顺势第30单手数;

         if(顺势空单()==31-1)
            空单下单量=顺势第31单手数;
               if(顺势空单()==32-1)
            空单下单量=顺势第32单手数;
               if(顺势空单()==33-1)
            空单下单量=顺势第33单手数;
            
               if(顺势空单()==34-1)
            空单下单量=顺势第34单手数;
               if(顺势空单()==35-1)
            空单下单量=顺势第35单手数;
               if(顺势空单()==36-1)
            空单下单量=顺势第36单手数;
               if(顺势空单()==37-1)
            空单下单量=顺势第37单手数;
            
               if(顺势空单()==38-1)
            空单下单量=顺势第38单手数;
            
                   
               if(顺势空单()==39-1)
            空单下单量=顺势第39单手数;
                   
               if(顺势空单()==40-1)
            空单下单量=顺势第40单手数;
                   
               if(顺势空单()==41-1)
            空单下单量=顺势第41单手数;
                   
               if(顺势空单()==42-1)
            空单下单量=顺势第42单手数;
                   
               if(顺势空单()==43-1)
            空单下单量=顺势第43单手数;
            
                   
               if(顺势空单()==44-1)
            空单下单量=顺势第44单手数;
            
                   
               if(顺势空单()==45-1)
            空单下单量=顺势第45单手数;
            
                  
               if(顺势空单()==46-1)
            空单下单量=顺势第46单手数;
            
                  
               if(顺势空单()==47-1)
            空单下单量=顺势第47单手数;
            
                  
               if(顺势空单()==48-1)
            空单下单量=顺势第48单手数;
            
                  
               if(顺势空单()==49-1)
            空单下单量=顺势第49单手数;
            
                  
               if(顺势空单()==50-1)
            空单下单量=顺势第50单手数;
            
            
                  
               if(顺势空单()>50-1)
            空单下单量=顺势第50单以后手数;


if(sellplus(Symbol(),NormalizeDouble(空单下单量*顺势手数系数*下单系数,2),0,0,注释+"顺"+TimeCurrent(),magic)>0) {}



 }
 
 
 
 
 
 
 
 
 
 
 
 
 
 }


























  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int buyplus(string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   int a=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY && PositionGetInteger(POSITION_MAGIC)==magic && PositionGetString(POSITION_COMMENT)==com)
           {
            a=1;
            return(0);
           }
        }
     }
   if(a==0)
     {
      a=buy(symbol,lots,slpoint,tppoint,com,magic);
     }
   return(a);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int buy(string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   if(!Campaign允许新风险())
      return 0;
   if(!Group风控允许下单(lots))
      return 0;


//--- 声明并初始化交易请求和交易请求结果
   MqlTradeRequest request= {};
   MqlTradeResult  result= {};
//--- 请求参数
   request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
   request.symbol   =Symbol();                              // 交易品种
   request.volume   =lots;                                   // 0.2 手交易量
   request.type     =ORDER_TYPE_BUY;                       // 订单类型
   request.price    =SymbolInfoDouble(Symbol(),SYMBOL_ASK); // 持仓价格
request.type_filling=ORDER_FILLING_IOC;
//if (slpoint>0||tppoint>0)

   if(slpoint!=0 && tppoint==0)


     {
      request.sl=SymbolInfoDouble(Symbol(),SYMBOL_ASK)-slpoint*Point();
      request.tp=0;
     }
   if(slpoint==0 && tppoint!=0)
     {

      request.sl=0;
      request.tp=SymbolInfoDouble(Symbol(),SYMBOL_ASK)+tppoint*Point();

     }

   if(slpoint==0 && tppoint==0)
     {
      request.sl=0;
      request.tp=0;

     }

   if(slpoint!=0 && tppoint!=0)
     {
      request.sl=SymbolInfoDouble(Symbol(),SYMBOL_ASK)-slpoint*Point();
      request.tp=SymbolInfoDouble(Symbol(),SYMBOL_ASK)+tppoint*Point();
     }

   request.deviation=5;                                     // 允许价格偏差
   request.magic    =magic;                          // 订单幻数
   request.comment=com;
//request.sl = SymbolInfoDouble(Symbol(), SYMBOL_ASK)-300*_Point;
//--- 发送请求
   if(!OrderSend(request,result))
      PrintFormat("OrderSend error %d",GetLastError());     // 如果不能发送请求，输出错误代码
//--- 操作信息
   PrintFormat("retcode=%u  deal=%I64u  order=%I64u",result.retcode,result.deal,result.order);

   return(result.order);

  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int sell(string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   if(!Campaign允许新风险())
      return 0;
   if(!Group风控允许下单(lots))
      return 0;


//--- 声明并初始化交易请求和交易请求结果
   MqlTradeRequest request= {};
   MqlTradeResult  result= {};
//--- 请求参数
   request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
   request.symbol   =Symbol();                              // 交易品种
   request.volume   =lots;                                   // 0.2 手交易量
   request.type     =ORDER_TYPE_SELL;                       // 订单类型
   request.price    =SymbolInfoDouble(Symbol(),SYMBOL_BID); // 持仓价格
request.type_filling=ORDER_FILLING_IOC;
//if (slpoint>0||tppoint>0)

   if(slpoint!=0 && tppoint==0)


     {
      request.sl=SymbolInfoDouble(Symbol(),SYMBOL_BID)-slpoint*Point();
      request.tp=0;
     }
   if(slpoint==0 && tppoint!=0)
     {

      request.sl=0;
      request.tp=SymbolInfoDouble(Symbol(),SYMBOL_BID)-tppoint*Point();

     }

   if(slpoint==0 && tppoint==0)
     {
      request.sl=0;
      request.tp=0;

     }

   if(slpoint!=0 && tppoint!=0)
     {
      request.sl=SymbolInfoDouble(Symbol(),SYMBOL_BID)+slpoint*Point();
      request.tp=SymbolInfoDouble(Symbol(),SYMBOL_BID)-tppoint*Point();
     }

   request.deviation=5;                                     // 允许价格偏差
   request.magic    =magic;                          // 订单幻数
   request.comment=com;
//request.sl = SymbolInfoDouble(Symbol(), SYMBOL_ASK)-300*_Point;
//--- 发送请求
   if(!OrderSend(request,result))
      PrintFormat("OrderSend error %d",GetLastError());     // 如果不能发送请求，输出错误代码
//--- 操作信息
   PrintFormat("retcode=%u  deal=%I64u  order=%I64u",result.retcode,result.deal,result.order);

   return(result.order);

  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int sellplus(string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   ulong a=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL && PositionGetInteger(POSITION_MAGIC)==magic && PositionGetString(POSITION_COMMENT)==com)
           {
            a=1;
            return(0);
           }
        }
     }
   if(a==0)
     {
      a=sell(symbol,lots,slpoint,tppoint,com,magic);
     }
   return(a);
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空单手数4()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
// for(int i=t-1; i>=0; i--)

   for(int i=0; i<t; i++)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);

                  //Print("空单手数()"+PositionGetDouble(POSITION_VOLUME));
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多单手数4()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=0; i<t; i++)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {
            if(magic==0)
              {
               openlots=PositionGetDouble(POSITION_VOLUME);
               // break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }















//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void closeallbuy(string symbol,int magic=0)
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {
            if(magic==0)
              {
               MqlTradeRequest request= {};
               MqlTradeResult  result= {};
               request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
               request.symbol   =symbol;                              // 交易品种
               request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
               request.type     =ORDER_TYPE_SELL;                        // 订单类型
               request.price    =SymbolInfoDouble(symbol,SYMBOL_BID); // 持仓价格
               request.deviation=100; // 允许价格偏差
               request.position =PositionGetTicket(i);
               if(!OrderSend(request,result))
                  PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =symbol;                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_SELL;                        // 订单类型
                  request.price    =SymbolInfoDouble(symbol,SYMBOL_BID); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
                 }
              }

           }
        }
     }
  }

//jy.closeallsell(Symbol(),magic);
void closeallsell(string symbol,int magic=0)
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
            if(magic==0)
              {
               MqlTradeRequest request= {};
               MqlTradeResult  result= {};
               request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
               request.symbol   =symbol;                              // 交易品种
               request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
               request.type     =ORDER_TYPE_BUY;                        // 订单类型
               request.price    =SymbolInfoDouble(symbol,SYMBOL_ASK); // 持仓价格
               request.deviation=100; // 允许价格偏差
               request.position =PositionGetTicket(i);
               if(!OrderSend(request,result))
                  PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =symbol;                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(symbol,SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
              }
           }
        }
     }
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多单利润()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
            if(magic==0)
              {
               double profit=PositionGetDouble(POSITION_PROFIT);
               double swap=PositionGetDouble(POSITION_SWAP);
               openlots+=PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP);
               // break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  double profit=PositionGetDouble(POSITION_PROFIT);
                  double swap=PositionGetDouble(POSITION_SWAP);
                  openlots+=PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空单利润()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
            if(magic==0)
              {
               double profit=PositionGetDouble(POSITION_PROFIT);
               double swap=PositionGetDouble(POSITION_SWAP);
               openlots=PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP);
               // break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  double profit=PositionGetDouble(POSITION_PROFIT);
                  double swap=PositionGetDouble(POSITION_SWAP);
                  openlots=PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double GetProfit()
  {
   double res=0;
   for(int i=0; i<PositionsTotal(); i++)
     {
      ulong ticket=PositionGetTicket(i);
      string ordsymbol = PositionGetString(POSITION_SYMBOL);
      long ordmagic = PositionGetInteger(POSITION_MAGIC);
      long ordtype = PositionGetInteger(POSITION_TYPE);
      double profit=PositionGetDouble(POSITION_PROFIT);
      double swap=PositionGetDouble(POSITION_SWAP);
      if(ordsymbol==Symbol() && (PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic))
        {
         if(ordtype==POSITION_TYPE_BUY)
           {
            res+=profit+swap;
           }
         if(ordtype==POSITION_TYPE_SELL)
           {
            res+=profit+swap;
           }
        }
     }
   return res;
  }
//+------------------------------------------------------------------+




//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 锁空单手数()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
            if(magic==0)
              {
               openlots=PositionGetDouble(POSITION_VOLUME)+openlots;
               // break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 锁多单手数()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {
            if(magic==0)
              {
               openlots=PositionGetDouble(POSITION_VOLUME)+openlots;
               // break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }





//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int 上单类型()
  {
   int res=9;
   for(int i=0; i<PositionsTotal(); i++)
     {
      ulong ticket=PositionGetTicket(i);
      string ordsymbol = PositionGetString(POSITION_SYMBOL);
      long ordmagic = PositionGetInteger(POSITION_MAGIC);
      long ordtype = PositionGetInteger(POSITION_TYPE);
      double profit=PositionGetDouble(POSITION_PROFIT);
      double swap=PositionGetDouble(POSITION_SWAP);
      if(ordsymbol==Symbol()
         && (PositionGetInteger(POSITION_MAGIC)==锁单magic)
        )
        {
         res=PositionGetInteger(POSITION_TYPE);
        }
     }
   return res;
  }





//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int 类型()
  {
   int res=9;
   for(int i=0; i<PositionsTotal(); i++)
     {
      ulong ticket=PositionGetTicket(i);
      string ordsymbol = PositionGetString(POSITION_SYMBOL);
      long ordmagic = PositionGetInteger(POSITION_MAGIC);
      long ordtype = PositionGetInteger(POSITION_TYPE);
      double profit=PositionGetDouble(POSITION_PROFIT);
      double swap=PositionGetDouble(POSITION_SWAP);
      if(ordsymbol==Symbol()
         && (PositionGetInteger(POSITION_MAGIC)==magic)
        )
        {
         res=PositionGetInteger(POSITION_TYPE);
        }
     }
   return res;
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 全平(string symbol)
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =symbol;                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(symbol,SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
              }
           }
        }
     }
  }
//+------------------------------------------------------------------+


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double formatlots(double lots)
  {
   double a=0;
   double minilots=SymbolInfoDouble(Symbol(),SYMBOL_VOLUME_MIN);
   double steplots=SymbolInfoDouble(Symbol(),SYMBOL_VOLUME_STEP);
   if(lots<minilots)
      return(0);
   else
     {
      double a1=MathFloor(lots/minilots)*minilots;
      a=a1+MathFloor((lots-a1)/steplots)*steplots;
     }
   return(a);
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 平多999()
  {
//Alert("3333333");
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {

            if(PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic)
              {
               MqlTradeRequest request= {};
               MqlTradeResult  result= {};
               request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
               request.symbol   =Symbol();                              // 交易品种
               request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
               request.type     =ORDER_TYPE_SELL;                        // 订单类型
               request.price    =SymbolInfoDouble(Symbol(),SYMBOL_BID); // 持仓价格
               request.deviation=100; // 允许价格偏差
               request.position =PositionGetTicket(i);
               if(!OrderSend(request,result))
                  PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
              }
           }

        }
     }
  }


//jy.closeallsell(Symbol(),magic);
void 平空999()
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =Symbol();                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(Symbol(),SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
              }
           }
        }
     }
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void OnChartEvent(const int id,
                  const long &lparam,
                  const double &dparam,
                  const string &sparam)
  {
   if(id==CHARTEVENT_OBJECT_CLICK)
     {

      if(sparam=="duo")
   {
   请求双向平仓并锁定();
   ObjectSetInteger(0,"duo",OBJPROP_STATE,false);
   return;
   }


      if(sparam=="平多单")
   {
   请求平多并锁定();
   ObjectSetInteger(0,"平多单",OBJPROP_STATE,false);
   return;
   }


    if(sparam=="平空单")
  {
   请求平空并锁定();
   ObjectSetInteger(0,"平空单",OBJPROP_STATE,false);
   return;
  }











      if(sparam=="kong")
        {
         ObjectsDeleteAll(0,1);

         ExpertRemove();
         //  jy.sell(Symbol(),jy.formatlots(Symbol(),lots),sl,tp,Symbol()+"sell",magic);
         ObjectSetInteger(0,"kong",OBJPROP_STATE,false);//设置按钮回复原状
        }


      if(sparam=="开始")
        {

         //  jy.sell(Symbol(),jy.formatlots(Symbol(),lots),sl,tp,Symbol()+"sell",magic);




         if(ObjectGetInteger(0,"开始",OBJPROP_STATE)==1)
           {
            ObjectSetInteger(0,"开始",OBJPROP_COLOR,clrRed);
            ObjectSetInteger(0,"开始",OBJPROP_BGCOLOR,clrRed);
            ObjectSetString(0,"开始",OBJPROP_TEXT,"EA开始");
           }
         else
           {
            ObjectSetInteger(0,"开始",OBJPROP_COLOR,clrRed);
            ObjectSetInteger(0,"开始",OBJPROP_BGCOLOR,clrRed);
            ObjectSetString(0,"开始",OBJPROP_TEXT,"EA暂停");
           }










        }


     }
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 平多盈利()
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY
            && (PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP))>0)
           {

            if(PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic)
              {
               MqlTradeRequest request= {};
               MqlTradeResult  result= {};
               request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
               request.symbol   =Symbol();                              // 交易品种
               request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
               request.type     =ORDER_TYPE_SELL;                        // 订单类型
               request.price    =SymbolInfoDouble(Symbol(),SYMBOL_BID); // 持仓价格
               request.deviation=100; // 允许价格偏差
               request.position =PositionGetTicket(i);
               if(!OrderSend(request,result))
                  PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
              }
           }

        }
     }
  }


//jy.closeallsell(Symbol(),magic);
void 平空盈利()
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL


            && (PositionGetDouble(POSITION_PROFIT)+PositionGetDouble(POSITION_SWAP))>0)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic||PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =Symbol();                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(Symbol(),SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
              }
           }
        }
     }
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 锁单手数()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol())
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==锁单magic)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }

//+------------------------------------------------------------------+






//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 平多()
  {
//Alert("3333333");
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY&&PositionGetInteger(POSITION_MAGIC)==magic)
           {


              {
               MqlTradeRequest request= {};
               MqlTradeResult  result= {};
               request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
               request.symbol   =Symbol();                              // 交易品种
               request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
               request.type     =ORDER_TYPE_SELL;                        // 订单类型
               request.price    =SymbolInfoDouble(Symbol(),SYMBOL_BID); // 持仓价格
               request.deviation=100; // 允许价格偏差
               request.position =PositionGetTicket(i);
                request.type_filling=ORDER_FILLING_IOC;
               if(!OrderSendAsync(request,result))
                  PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
               else
                 {
                  多运行=1;
                  Print("平多成功"+多运行);
                 }
              }
           }

        }
     }
  }


//jy.closeallsell(Symbol(),magic);
void 平空()
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL&&PositionGetInteger(POSITION_MAGIC)==magic)
           {

              {

                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =Symbol();                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(Symbol(),SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  request.type_filling=ORDER_FILLING_IOC;

                  if(!OrderSendAsync(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                  else
                    {
                     空运行=1;
                     Print("平空成功"+空运行);
                    }
                 }
              }
           }
        }
     }
  }






//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int danshu(string symbol,ENUM_POSITION_TYPE type,int magic=0)
  {
   int a=0;
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==type)
           {
            if(magic==0)
              {
               a++;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  a++;
                 }
              }
           }
        }
     }
   return(a);
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多单利润2()
  {
   double res=0;
   for(int i=0; i<PositionsTotal(); i++)
     {
      ulong ticket=PositionGetTicket(i);
      string ordsymbol = PositionGetString(POSITION_SYMBOL);
      long ordmagic = PositionGetInteger(POSITION_MAGIC);
      long ordtype = PositionGetInteger(POSITION_TYPE);
      double profit=PositionGetDouble(POSITION_PROFIT);
      double swap=PositionGetDouble(POSITION_SWAP);
      if(ordsymbol==Symbol() && PositionGetInteger(POSITION_MAGIC)==magic)
        {
         if(ordtype==POSITION_TYPE_BUY)
           {
            res+=profit+swap;
           }

        }
     }
   return res;
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空单利润2()
  {
   double res=0;
   for(int i=0; i<PositionsTotal(); i++)
     {
      ulong ticket=PositionGetTicket(i);
      string ordsymbol = PositionGetString(POSITION_SYMBOL);
      long ordmagic = PositionGetInteger(POSITION_MAGIC);
      long ordtype = PositionGetInteger(POSITION_TYPE);
      double profit=PositionGetDouble(POSITION_PROFIT);
      double swap=PositionGetDouble(POSITION_SWAP);
      if(ordsymbol==Symbol() && PositionGetInteger(POSITION_MAGIC)==magic)
        {

         if(ordtype==POSITION_TYPE_SELL)
           {
            res+=profit+swap;
           }
        }
     }
   return res;
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int zuijindan(string symbol,ENUM_POSITION_TYPE type,double &openprice,datetime &opentime,double &openlots,double &opensl,double &opentp,int magic=0)
  {
   openprice=0;
   opentime=0;
   openlots=0;
   opensl=0;
   opentp=0;
   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol && PositionGetInteger(POSITION_TYPE)==type)
           {
            if(magic==0)
              {
               openprice=PositionGetDouble(POSITION_PRICE_OPEN);
               opentime=PositionGetInteger(POSITION_TIME);
               openlots=PositionGetDouble(POSITION_VOLUME);
               opensl=PositionGetDouble(POSITION_SL);
               opentp=PositionGetDouble(POSITION_TP);
               ticket=PositionGetInteger(POSITION_TICKET);
               break;
              }
            else
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  openprice=PositionGetDouble(POSITION_PRICE_OPEN);
                  opentime=PositionGetInteger(POSITION_TIME);
                  openlots=PositionGetDouble(POSITION_VOLUME);
                  opensl=PositionGetDouble(POSITION_SL);
                  opentp=PositionGetDouble(POSITION_TP);
                  ticket=PositionGetInteger(POSITION_TICKET);
                  break;
                 }
              }
           }
        }
     }
   return(ticket);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 时间限制交易1()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA开始时间1);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA结束时间1);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 时间限制交易2()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA开始时间2);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA结束时间2);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 时间限制交易3()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA开始时间3);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA结束时间3);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 空止盈(int 止盈)
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL


            && PositionGetDouble(POSITION_PRICE_OPEN)-SymbolInfoDouble(Symbol(),SYMBOL_ASK)>=(Point()*止盈)&&止盈>0)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =Symbol();                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_BUY;                        // 订单类型
                  request.price    =SymbolInfoDouble(Symbol(),SYMBOL_ASK); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
              }
           }
        }
     }
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 多止盈(int 止盈)
  {
   int t=PositionsTotal();
   for(int i=t-1; i>=0; i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY


            && SymbolInfoDouble(Symbol(),SYMBOL_BID)-PositionGetDouble(POSITION_PRICE_OPEN)>=(Point()*止盈)&&止盈>0)
           {

              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action   =TRADE_ACTION_DEAL;                     // 交易操作类型
                  request.symbol   =Symbol();                              // 交易品种
                  request.volume   =PositionGetDouble(POSITION_VOLUME); // 0.1手交易量
                  request.type     =ORDER_TYPE_SELL;                        // 订单类型
                  request.price    =SymbolInfoDouble(Symbol(),SYMBOL_BID); // 持仓价格
                  request.deviation=100; // 允许价格偏差
                  request.position =PositionGetTicket(i);
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());   // 如果不能发送请求，输出错误
                 }
              }
           }
        }
     }
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void button(string name,string text,int x,int y,int xsize,int ysize,int zhongxin=0,color colo=clrWhite,int fontsize=8,int sub_window=0)
  {
   ObjectCreate(0,name,OBJ_BUTTON,sub_window,0,0);
   if(ObjectGetInteger(0,name,OBJPROP_CORNER)!=zhongxin)
     {
      ObjectSetInteger(0,name,OBJPROP_CORNER,zhongxin);
     }
   if(ObjectGetInteger(0,name,OBJPROP_XDISTANCE)!=x)
     {
      ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
     }
   if(ObjectGetInteger(0,name,OBJPROP_YDISTANCE)!=y)
     {
      ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
     }
   if(ObjectGetInteger(0,name,OBJPROP_XSIZE)!=xsize)
     {
      ObjectSetInteger(0,name,OBJPROP_XSIZE,xsize);
     }
   if(ObjectGetInteger(0,name,OBJPROP_YSIZE)!=ysize)
     {
      ObjectSetInteger(0,name,OBJPROP_YSIZE,ysize);
     }
   if(ObjectGetInteger(0,name,OBJPROP_FONTSIZE)!=fontsize)
     {
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,fontsize);
     }
   if(ObjectGetInteger(0,name,OBJPROP_COLOR)!=colo)
     {
      ObjectSetInteger(0,name,OBJPROP_COLOR,colo);
     }
   if(ObjectGetString(0,name,OBJPROP_TEXT)!=text)
     {
      ObjectSetString(0,name,OBJPROP_TEXT,text);
     }

   ObjectSetInteger(0,name,OBJPROP_BGCOLOR,clrDarkBlue); //按钮背景颜色

  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool anniu1(string niame,color ys,int x,int y,int z,string sting_1,string sting_2,int c,int k)
  {

   ObjectCreate(0,niame,OBJ_BUTTON,0,100,100);  //创建按钮
   ObjectSetInteger(0,niame,OBJPROP_XDISTANCE,x);//按钮x轴
   ObjectSetInteger(0,niame,OBJPROP_YDISTANCE,y); //按钮y轴
   ObjectSetInteger(0,niame,OBJPROP_COLOR,clrWhite); //插入文字颜色
   ObjectSetInteger(0,niame,OBJPROP_XSIZE,c);//按钮长度
   ObjectSetInteger(0,niame,OBJPROP_YSIZE,k);//按钮宽度
   ObjectSetString(0,niame,OBJPROP_FONT,"Arial"); //插入文字字体
   ObjectSetInteger(0,niame,OBJPROP_FONTSIZE,8); //插入文字大小
   ObjectSetInteger(0,niame,OBJPROP_SELECTABLE,0); //1代表按钮可被选取，0 代表不可选取。
// ObjectSetInteger(0,niame,OBJPROP_CORNER,z);////放哪个角落（上下左右）
   bool 是否开启=ObjectGetInteger(0,niame,OBJPROP_STATE); //false为关闭，1为开启。
   string 按钮文字=sting_1;
   color  背景颜色=ys;
   if(是否开启==true)
     {
      按钮文字=sting_2;
      背景颜色=clrRed;
     }
   ObjectSetInteger(0,niame,OBJPROP_BGCOLOR,背景颜色); //按钮背景颜色
   ObjectSetString(0,niame,OBJPROP_TEXT,按钮文字);//按钮插入文字
   ObjectSetInteger(0,niame,OBJPROP_CORNER,0);
   return(是否开启);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 按钮(string name,string txt1,string txt2,int XX,int YX,int XL,int YL,int WZ,color A,color B)
  {
   if(ObjectFind(0,name)==-1)
     {
      ObjectCreate(0,name,OBJ_BUTTON,0,0,0);
      ObjectSetInteger(0,name,OBJPROP_XDISTANCE,XX);
      ObjectSetInteger(0,name,OBJPROP_YDISTANCE,YX);
      ObjectSetInteger(0,name,OBJPROP_XSIZE,XL);
      ObjectSetInteger(0,name,OBJPROP_YSIZE,YL);
      ObjectSetString(0,name,OBJPROP_FONT,"微软雅黑");
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,9);
      ObjectSetInteger(0,name,OBJPROP_CORNER,WZ);
     }

   if(ObjectGetInteger(0,name,OBJPROP_STATE)==1)
     {
      ObjectSetInteger(0,name,OBJPROP_COLOR,A);
      ObjectSetInteger(0,name,OBJPROP_BGCOLOR,B);
      ObjectSetString(0,name,OBJPROP_TEXT,txt1);
     }
   else
     {
      ObjectSetInteger(0,name,OBJPROP_COLOR,B);
      ObjectSetInteger(0,name,OBJPROP_BGCOLOR,A);
      ObjectSetString(0,name,OBJPROP_TEXT,txt2);
     }
  }




//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 文字(string name,string txt1,string txt2,int XX,int YX,int XL,int YL,int WZ,color A,color B)
  {
   if(ObjectFind(0,name)==-1)
     {
      ObjectCreate(0,name,OBJ_LABEL,0,0,0);
      ObjectSetInteger(0,name,OBJPROP_XDISTANCE,XX);
      ObjectSetInteger(0,name,OBJPROP_YDISTANCE,YX);
      ObjectSetInteger(0,name,OBJPROP_XSIZE,XL);
      ObjectSetInteger(0,name,OBJPROP_YSIZE,YL);
      ObjectSetString(0,name,OBJPROP_FONT,"微软雅黑");
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,9);
      ObjectSetInteger(0,name,OBJPROP_CORNER,WZ);
     }


  }

color yanse= clrYellow; //

int 文字大小= 10; //
void wenzi(string name,string text,int x,int y,int zhongxin=0,color colo=clrRed,int fontsize=10,int sub_window=0)
  {
   ObjectCreate(0,name,OBJ_LABEL,sub_window,0,0);
   if(ObjectGetInteger(0,name,OBJPROP_CORNER)!=zhongxin)
     {
      ObjectSetInteger(0,name,OBJPROP_CORNER,zhongxin);
     }
   if(ObjectGetInteger(0,name,OBJPROP_XDISTANCE)!=x)
     {
      ObjectSetInteger(0,name,OBJPROP_XDISTANCE,x);
     }
   if(ObjectGetInteger(0,name,OBJPROP_YDISTANCE)!=y)
     {
      ObjectSetInteger(0,name,OBJPROP_YDISTANCE,y);
     }
   if(ObjectGetInteger(0,name,OBJPROP_FONTSIZE)!=fontsize)
     {
      ObjectSetInteger(0,name,OBJPROP_FONTSIZE,fontsize);
     }
   if(ObjectGetInteger(0,name,OBJPROP_COLOR)!=colo)
     {
      ObjectSetInteger(0,name,OBJPROP_COLOR,colo);
     }
   if(ObjectGetString(0,name,OBJPROP_TEXT)!=text)
     {
      ObjectSetString(0,name,OBJPROP_TEXT,text);
     }
  }




//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int 返回一周的每天(datetime aTime)
  {
   MqlDateTime stm;
   TimeToStruct(aTime,stm);
   return(stm.day_of_week);
  }


//+------------------------------------------------------------------+
//| 删除当前货币对指定类型的所有挂单                                  |
//| 参数:                                                            |
//|   order_type - 要删除的订单类型                                  |
//|   magic      - 魔术码 (0表示所有魔术码)                          |
//+------------------------------------------------------------------+
int 删除挂单函数(ENUM_ORDER_TYPE order_type, long magic = 0)
  {
   int count = 0; // 成功删除的订单计数
   string current_symbol = Symbol(); // 获取当前图表货币对

// 遍历所有订单（从后往前遍历，避免索引问题）
   for(int i = OrdersTotal() - 1; i >= 0; i--)
     {
      // 获取订单
      if(OrderGetTicket(i))
        {
         // 获取订单属性
         string order_symbol = OrderGetString(ORDER_SYMBOL);
         long order_magic = OrderGetInteger(ORDER_MAGIC);
         ENUM_ORDER_TYPE current_order_type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
         ulong order_ticket = OrderGetTicket(i);

         // 检查是否符合删除条件：
         // 1. 订单品种是当前货币对
         // 2. 订单类型匹配指定类型
         // 3. 魔术码匹配（如果提供了非零魔术码）
         bool symbol_match = (order_symbol == current_symbol);
         bool type_match = (current_order_type == order_type);
         bool magic_match = (magic == 0 || order_magic == magic);

         if(symbol_match && type_match && magic_match)
           {
            // 创建交易请求
            MqlTradeRequest request;
            MqlTradeResult result;
            ZeroMemory(request);
            ZeroMemory(result);

            request.action = TRADE_ACTION_REMOVE;
            request.order = order_ticket;

            // 发送删除请求
            if(OrderSend(request, result) && result.retcode == TRADE_RETCODE_DONE)
              {
               count++;
               Print("已删除挂单 #", order_ticket, " 类型: ", EnumToString(order_type));
              }
            else
              {
               Print("删除挂单失败 #", order_ticket, " 错误: ", result.retcode);
              }
           }
        }
     }

   return count; // 返回成功删除的订单数量
  }

//+------------------------------------------------------------------+
//| 函数：计算指定品种和魔术码的BuyStop挂单数量                       |
//| 参数：                                                            |
//|   symbol    - 交易品种，如"EURUSD"，默认NULL表示当前品种          |
//|   magic     - 魔术码，默认0表示不限制魔术码                       |
//| 返回值：BuyStop挂单数量                                           |
//+------------------------------------------------------------------+
int 多单挂单函数(string symbol = NULL, long magic = 0)
  {
   int count = 0; // 初始化计数器

// 如果未指定品种，则使用当前图表的品种
   if(symbol == NULL)
      symbol = Symbol();

// 遍历所有活动挂单
   for(int i = 0; i < OrdersTotal(); i++)
     {
      // 选择订单
      if(OrderGetTicket(i))
        {
         // 获取订单类型
         ENUM_ORDER_TYPE order_type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);

         // 检查订单品种是否匹配
         bool symbol_match = (OrderGetString(ORDER_SYMBOL) == symbol);

         // 检查魔术码是否匹配（如果magic参数不为0）
         bool magic_match = (magic == 0) || (OrderGetInteger(ORDER_MAGIC) == magic);

         // 如果是BUY_STOP订单且品种和魔术码匹配，则增加计数:cite[3]
         if(order_type == ORDER_TYPE_BUY_STOP && symbol_match && magic_match)
            count++;
        }
     }

   return count; // 返回计数结果
  }



//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int 空单挂单函数(string symbol = NULL, long magic = 0)
  {
   int count = 0; // 初始化计数器

// 如果未指定品种，则使用当前图表的品种
   if(symbol == NULL)
      symbol = Symbol();

// 遍历所有活动挂单
   for(int i = 0; i < OrdersTotal(); i++)
     {
      // 选择订单
      if(OrderGetTicket(i))
        {
         // 获取订单类型
         ENUM_ORDER_TYPE order_type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);

         // 检查订单品种是否匹配
         bool symbol_match = (OrderGetString(ORDER_SYMBOL) == symbol);

         // 检查魔术码是否匹配（如果magic参数不为0）
         bool magic_match = (magic == 0) || (OrderGetInteger(ORDER_MAGIC) == magic);

         // 如果是BUY_STOP订单且品种和魔术码匹配，则增加计数:cite[3]
         if(order_type == ORDER_TYPE_SELL_STOP && symbol_match && magic_match)
            count++;
        }
     }

   return count; // 返回计数结果
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int sellgua(double guaprice, string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   if(!Campaign允许新风险())
      return 0;
   if(!Group风控允许下单(lots))
      return 0;
   guaprice=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
   MqlTradeRequest request= {};
   MqlTradeResult  result= {};
   request.action=TRADE_ACTION_PENDING;
   request.symbol=symbol;
   request.type_filling=ORDER_FILLING_IOC;
   double bidp=SymbolInfoDouble(symbol,SYMBOL_BID);
   if(guaprice<bidp)
     {
      request.type=ORDER_TYPE_SELL_STOP;
     }
   if(guaprice>bidp)
     {
      request.type=ORDER_TYPE_SELL_LIMIT;
     }
   request.volume=lots;
   request.deviation=100;
   request.price=guaprice;
   if(slpoint>SymbolInfoInteger(symbol,SYMBOL_TRADE_STOPS_LEVEL))
     {
      request.sl=guaprice+slpoint*SymbolInfoDouble(symbol,SYMBOL_POINT);
     }
   if(tppoint>SymbolInfoInteger(symbol,SYMBOL_TRADE_STOPS_LEVEL))
     {
      request.tp=guaprice-tppoint*SymbolInfoDouble(symbol,SYMBOL_POINT);
     }
   request.comment=com;
   request.magic=magic;
//--- 发送请求
   if(!OrderSend(request,result))
      PrintFormat("OrderSend error %d",GetLastError());     // 如果不能发送请求，输出错误代码
   return(result.order);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
int buygua(double guaprice, string symbol,double lots,int slpoint,int tppoint,string com,int magic)
  {
   if(!Campaign允许新风险())
      return 0;
   if(!Group风控允许下单(lots))
      return 0;
   guaprice=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
   MqlTradeRequest request= {};
   MqlTradeResult  result= {};
   request.action=TRADE_ACTION_PENDING;
   request.type_filling=ORDER_FILLING_IOC;
   request.symbol=symbol;
   double askp=SymbolInfoDouble(symbol,SYMBOL_ASK);
   if(guaprice>askp)
     {
      request.type=ORDER_TYPE_BUY_STOP;
     }
   if(guaprice<askp)
     {
      request.type=ORDER_TYPE_BUY_LIMIT;
     }
   request.volume=lots;
   request.deviation=100;
   request.price=guaprice;
   if(slpoint>SymbolInfoInteger(symbol,SYMBOL_TRADE_STOPS_LEVEL))
     {
      request.sl=guaprice-slpoint*SymbolInfoDouble(symbol,SYMBOL_POINT);
     }
   if(tppoint>SymbolInfoInteger(symbol,SYMBOL_TRADE_STOPS_LEVEL))
     {
      request.tp=guaprice+tppoint*SymbolInfoDouble(symbol,SYMBOL_POINT);
     }
   request.comment=com;
   request.magic=magic;
//--- 发送请求
   if(!OrderSend(request,result))
      PrintFormat("OrderSend error %d",GetLastError());     // 如果不能发送请求，输出错误代码
   return(result.order);
  }

// guamodify(Symbol(),ORDER_TYPE_BUY_LIMIT,-1,1.0681,1.065,1.069)

// guamodify(Symbol(),ORDER_TYPE_BUY_STOP,-1,3390,0,0);
void guamodify(string symbol,ENUM_ORDER_TYPE type,double guaprice,double limitprice,double sl,double tp,int magic=0)
  {
   if(!Campaign允许新风险())
      return;
   int t=OrdersTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(OrderGetTicket(i)>0)
        {
         if(OrderGetString(ORDER_SYMBOL)==symbol)
           {
            if(type==ORDER_TYPE_BUY_LIMIT || type==ORDER_TYPE_BUY_STOP || type==ORDER_TYPE_SELL_LIMIT || type==ORDER_TYPE_SELL_STOP)
              {
               if(magic==0)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action=TRADE_ACTION_MODIFY;
                  request.type=type;
                  request.order=OrderGetTicket(i);
                  request.symbol=symbol;
                  request.sl=NormalizeDouble(sl,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  request.tp=NormalizeDouble(tp,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(guaprice!=0)
                    {
                     request.price=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                    }
                  if(sl<0)
                     request.sl=NormalizeDouble(OrderGetDouble(ORDER_SL),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(tp<0)
                     request.tp=NormalizeDouble(OrderGetDouble(ORDER_TP),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(guaprice<0)
                     request.price=NormalizeDouble(OrderGetDouble(ORDER_PRICE_OPEN),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
               else
                 {
                  if(OrderGetInteger(ORDER_MAGIC)==magic)
                    {
                     MqlTradeRequest request= {};
                     MqlTradeResult  result= {};
                     request.action=TRADE_ACTION_MODIFY;
                     request.type=type;
                     request.order=OrderGetTicket(i);
                     request.symbol=symbol;
                     request.sl=NormalizeDouble(sl,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     request.tp=NormalizeDouble(tp,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(guaprice!=0)
                       {
                        request.price=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                       }
                     if(sl<0)
                        request.sl=NormalizeDouble(OrderGetDouble(ORDER_SL),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(tp<0)
                        request.tp=NormalizeDouble(OrderGetDouble(ORDER_TP),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(guaprice<0)
                        request.price=NormalizeDouble(OrderGetDouble(ORDER_PRICE_OPEN),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(!OrderSend(request,result))
                        PrintFormat("OrderSend error %d",GetLastError());
                    }
                 }
              }
            if(type==ORDER_TYPE_BUY_STOP_LIMIT || type==ORDER_TYPE_SELL_STOP_LIMIT)
              {
               if(magic==0)
                 {
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};
                  request.action=TRADE_ACTION_MODIFY;
                  request.type=type;
                  request.order=OrderGetTicket(i);
                  request.symbol=symbol;
                  request.sl=NormalizeDouble(sl,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  request.tp=NormalizeDouble(tp,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(guaprice!=0)
                    {
                     request.price=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                    }
                  if(limitprice!=0)
                    {
                     request.stoplimit=NormalizeDouble(limitprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                    }
                  if(sl<0)
                     request.sl=NormalizeDouble(OrderGetDouble(ORDER_SL),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(tp<0)
                     request.tp=NormalizeDouble(OrderGetDouble(ORDER_TP),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(guaprice<0)
                     request.price=NormalizeDouble(OrderGetDouble(ORDER_PRICE_OPEN),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(limitprice<0)
                     request.stoplimit=NormalizeDouble(OrderGetDouble(ORDER_PRICE_STOPLIMIT),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                  if(!OrderSend(request,result))
                     PrintFormat("OrderSend error %d",GetLastError());
                 }
               else
                 {
                  if(OrderGetInteger(ORDER_MAGIC)==magic)
                    {
                     MqlTradeRequest request= {};
                     MqlTradeResult  result= {};
                     request.action=TRADE_ACTION_MODIFY;
                     request.type=type;
                     request.order=OrderGetTicket(i);
                     request.symbol=symbol;
                     request.sl=NormalizeDouble(sl,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     request.tp=NormalizeDouble(tp,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(guaprice!=0)
                       {
                        request.price=NormalizeDouble(guaprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                       }
                     if(limitprice!=0)
                       {
                        request.stoplimit=NormalizeDouble(limitprice,(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                       }
                     if(sl<0)
                        request.sl=NormalizeDouble(OrderGetDouble(ORDER_SL),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(tp<0)
                        request.tp=NormalizeDouble(OrderGetDouble(ORDER_TP),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(guaprice<0)
                        request.price=NormalizeDouble(OrderGetDouble(ORDER_PRICE_OPEN),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(limitprice<0)
                        request.stoplimit=NormalizeDouble(OrderGetDouble(ORDER_PRICE_STOPLIMIT),(int)SymbolInfoInteger(symbol,SYMBOL_DIGITS));
                     if(!OrderSend(request,result))
                        PrintFormat("OrderSend error %d",GetLastError());
                    }
                 }
              }
           }
        }
     }
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 修改多单1(string symbol,ENUM_POSITION_TYPE type,double sl,double tp,int magic=0)
  {
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol)
           {
            if(PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
              {
               if(PositionGetInteger(POSITION_MAGIC) == magic)
                 {
                  //--- 声明并初始化交易请求和交易请求结果
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};


                  request.action=TRADE_ACTION_SLTP;
                  request.position=PositionGetTicket(i);//
                  request.symbol=symbol;
                  // request.type_filling=ORDER_FILLING_FOK;
request.type_filling=ORDER_FILLING_IOC;

                  //PositionGetDouble(POSITION_TP


                  //Print("编译"+NormalizeDouble(PositionGetDouble(POSITION_TP),Digits()));

                  if(sl!=0)
                    {
                     //Print("66666666666");
                     request.sl=NormalizeDouble(sl,Digits());
                     if(!OrderSend(request,result))
                        PrintFormat("OrderSend error %d",GetLastError());
                    }
                  if(tp!=0&&NormalizeDouble(tp,Digits())!=NormalizeDouble(PositionGetDouble(POSITION_TP),Digits()))
                    {
                     // Print("编译"+ PositionGetDouble(POSITION_TP) );

                     // if(NormalizeDouble( request.tp,Digits())!=NormalizeDouble(tp,Digits()))
                       {
                        //PositionGetDouble(POSITION_TP)
                        request.tp=NormalizeDouble(tp,Digits());
                        if(!OrderSend(request,result))
                           PrintFormat("OrderSend error %d",GetLastError());
                       }
                    }

                  // Print("止盈点数"+ request.tp);
                  //Print("模式"+SymbolInfoInteger(Symbol(),SYMBOL_FILLING_MODE));

                 }

              }

           }
        }
     }
  }

//+------------------------------------------------------------------+


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
void 修改空单1(string symbol,ENUM_POSITION_TYPE type,double sl,double tp,int magic=0)
  {
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==symbol)
           {
            if(PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
              {
               if(PositionGetInteger(POSITION_MAGIC) == magic)
                 {
                  //--- 声明并初始化交易请求和交易请求结果
                  MqlTradeRequest request= {};
                  MqlTradeResult  result= {};


                  request.action=TRADE_ACTION_SLTP;
                  request.position=PositionGetTicket(i);//
                  request.symbol=symbol;
                  // request.type_filling=ORDER_FILLING_FOK;

request.type_filling=ORDER_FILLING_IOC;
                  //PositionGetDouble(POSITION_TP


                  //Print("编译"+NormalizeDouble(PositionGetDouble(POSITION_TP),Digits()));

                  if(sl!=0)
                    {
                     //Print("66666666666");
                     request.sl=NormalizeDouble(sl,Digits());
                     if(!OrderSend(request,result))
                        PrintFormat("OrderSend error %d",GetLastError());
                    }
                  if(tp!=0&&NormalizeDouble(tp,Digits())!=NormalizeDouble(PositionGetDouble(POSITION_TP),Digits()))
                    {
                     // Print("编译"+ PositionGetDouble(POSITION_TP) );

                     // if(NormalizeDouble( request.tp,Digits())!=NormalizeDouble(tp,Digits()))
                       {
                        //PositionGetDouble(POSITION_TP)
                        request.tp=NormalizeDouble(tp,Digits());
                        if(!OrderSend(request,result))
                           PrintFormat("OrderSend error %d",GetLastError());
                       }
                    }

                  // Print("止盈点数"+ request.tp);
                  //Print("模式"+SymbolInfoInteger(Symbol(),SYMBOL_FILLING_MODE));

                 }

              }

           }
        }
     }
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多成本()
  {
   double Tmp=0;
   double TotalLots=0;
   double openprice=0;
   double opentime=0;
   double openlots=0;
   double opensl=0;
   double opentp=0;
   int ticket=0;
   string value="";
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {

                  //if ( PositionGetString(POSITION_COMMENT)==注释 )
                  openprice=PositionGetDouble(POSITION_PRICE_OPEN);

                  Tmp+=PositionGetDouble(POSITION_PRICE_OPEN)*PositionGetDouble(POSITION_VOLUME);;
                  TotalLots+=PositionGetDouble(POSITION_VOLUME);;
                 }
              }
           }
        }
     }
   if(TotalLots <= 0.0)
      return(0.0);

   return(Tmp/TotalLots);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空成本()
  {
   double Tmp=0;
   double TotalLots=0;
   double openprice=0;
   double opentime=0;
   double openlots=0;
   double opensl=0;
   double opentp=0;
   int ticket=0;
   string value="";
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {

                  //if ( PositionGetString(POSITION_COMMENT)==注释 )
                  openprice=PositionGetDouble(POSITION_PRICE_OPEN);

                  Tmp+=PositionGetDouble(POSITION_PRICE_OPEN)*PositionGetDouble(POSITION_VOLUME);;
                  TotalLots+=PositionGetDouble(POSITION_VOLUME);;
                 }
              }
           }
        }
     }
   if(TotalLots <= 0.0)
      return(0.0);

   return(Tmp/TotalLots);
  }





//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 平仓时间限制交易1()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓开始时间1);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓结束时间1);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 平仓时间限制交易2()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓开始时间2);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓结束时间2);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
bool 平仓时间限制交易3()
  {
   if(时间使用方式==2)
      Time10=TimeCurrent();

   else
      Time10=TimeLocal();

   bool 时间可交易1=false;

   int StartTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓开始时间3);
   int EndTime1=StringToTime(TimeToString(Time10,TIME_DATE)+" "+EA平仓结束时间3);
   if(StartTime1 < EndTime1 && Time10 > StartTime1 && Time10 < EndTime1)
      时间可交易1 =true;
   if(StartTime1 > EndTime1 &&(Time10 > StartTime1 || Time10 < EndTime1))
      时间可交易1=true;


   if(时间控制开关==false)
      return(true);
   if(时间控制开关==true&&时间可交易1==true)
      return(true);

   return(false);
  }
//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多单最高价格()
  {
   double openprice=0;
   double opentime=0;
   double openlots=0;
   double opensl=0;
   double opentp=0;
   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {

                  if(openprice<PositionGetDouble(POSITION_PRICE_OPEN))
                     openprice=PositionGetDouble(POSITION_PRICE_OPEN);

                  // break;
                 }
              }
           }
        }
     }
   return(openprice);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 多单最低价格()
  {
   double 价格;
   价格=多单最高价格();
   double openprice=0;
   double opentime=0;
   double openlots=0;
   double opensl=0;
   double opentp=0;
   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {

                  if(价格>PositionGetDouble(POSITION_PRICE_OPEN))
                     价格=PositionGetDouble(POSITION_PRICE_OPEN);

                  // break;
                 }
              }
           }
        }
     }
   return(价格);
  }





//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空单最高价格()
  {
   double openprice=0;
   double opentime=0;
   double openlots=0;
   double opensl=0;
   double opentp=0;
   int ticket=0;
   int t=PositionsTotal();
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {


              {
               if(PositionGetInteger(POSITION_MAGIC)==magic)
                 {

                  if(openprice<PositionGetDouble(POSITION_PRICE_OPEN))
                     openprice=PositionGetDouble(POSITION_PRICE_OPEN);

                  // break;
                 }
              }
           }
        }
     }
   return(openprice);
  }



double 获取挂单价格(ENUM_ORDER_TYPE targetType, string symbol = NULL, long magicValue = 0)
{
   if(symbol == NULL)
      symbol = Symbol();

   for(int i = OrdersTotal() - 1; i >= 0; i--)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket <= 0)
         continue;

      string orderSymbol = OrderGetString(ORDER_SYMBOL);
      long   orderMagic  = OrderGetInteger(ORDER_MAGIC);
      ENUM_ORDER_TYPE orderType = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);

      bool symbolMatch = (orderSymbol == symbol);
      bool magicMatch  = (magicValue == 0 || orderMagic == magicValue);

      if(symbolMatch && magicMatch && orderType == targetType)
      {
         return OrderGetDouble(ORDER_PRICE_OPEN);
      }
   }

   return 0;
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 挂单空价格()
  {

   double openlots;

   int ticket=0;
   int t=PositionsTotal();
// for(int i=t-1; i>=0; i--)

   for(int i=0; i<t; i++)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol()&&PositionGetInteger(POSITION_MAGIC)==magic)
           {

              {
               long orderType = OrderGetInteger(ORDER_TYPE);
               //ENUM_ORDER_TYPE order_type = (ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE);
               if(orderType= ORDER_TYPE_SELL_STOP)
                 {
                  openlots=PositionGetDouble(POSITION_VOLUME);

                  //Print("空单手数()"+PositionGetDouble(POSITION_VOLUME));
                  // break;
                 }
              }
           }
        }
     }
   return(openlots);
  }


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 空单挂单价格(string symbol = NULL, long magicValue = 0)
{
   return 获取挂单价格(ORDER_TYPE_SELL_STOP, symbol, magicValue);
}


//+------------------------------------------------------------------+
//| 函数：获取所有SellStop挂单的价格                                |
//+------------------------------------------------------------------+
void GetSellStopPrices(double &prices[])
{
   ArrayFree(prices);

   for(int i = 0; i < OrdersTotal(); i++)
   {
      ulong ticket = OrderGetTicket(i);
      if(ticket <= 0)
         continue;

      if(OrderGetString(ORDER_SYMBOL) != Symbol())
         continue;

      if(OrderGetInteger(ORDER_MAGIC) != magic)
         continue;

      if((ENUM_ORDER_TYPE)OrderGetInteger(ORDER_TYPE) != ORDER_TYPE_SELL_STOP)
         continue;

      double price = OrderGetDouble(ORDER_PRICE_OPEN);

      int size = ArraySize(prices);
      ArrayResize(prices, size + 1);
      prices[size] = price;
   }
}

//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+
double 挂空价格()
{
   return 获取挂单价格(ORDER_TYPE_SELL_STOP, Symbol(), magic);
}


//+------------------------------------------------------------------+
//|                                                                  |
//+------------------------------------------------------------------+

int 逆势多单()
  {
   int a=0;
   int t=PositionsTotal(); 
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {
       
              {
                if(PositionGetInteger(POSITION_MAGIC)==magic&&PositionGetDouble(POSITION_PRICE_OPEN)<首单多价格())
                 {
                  a++;
                 }
              }
           }
        }
     }
   return(a);
  }
  
  int 顺势多单()
  {
   int a=0;
   int t=PositionsTotal(); 
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_BUY)
           {
       
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic&&PositionGetDouble(POSITION_PRICE_OPEN)>首单多价格())
                 {
                  a++;
                 }
              }
           }
        }
     }
   return(a);
  }
  
  
  
  
  
   int 顺势空单()
  {
   int a=0;
   int t=PositionsTotal(); 
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
       
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic&&PositionGetDouble(POSITION_PRICE_OPEN)<首单空价格())
                 {
                  a++;
                 }
              }
           }
        }
     }
   return(a);
  }

  
  
  
  
  int 逆势空单()
  {
   int a=0;
   int t=PositionsTotal(); 
   for(int i=t-1;i>=0;i--)
     {
      if(PositionGetTicket(i)>0)
        {
         if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL)
           {
       
              {
               if(PositionGetInteger(POSITION_MAGIC)==magic&&PositionGetDouble(POSITION_PRICE_OPEN)>首单空价格())
                 {
                  a++;
                 }
              }
           }
        }
     }
   return(a);
  }

double 首单多价格()
{
   double firstPrice = 0;
   datetime firstTime = 0;

   int t = PositionsTotal();
   for(int i = t - 1; i >= 0; i--)
   {
      if(PositionGetTicket(i) > 0)
      {
         if(PositionGetString(POSITION_SYMBOL) == Symbol() &&
            PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY &&
            PositionGetInteger(POSITION_MAGIC) == magic)
         {
            datetime posTime = (datetime)PositionGetInteger(POSITION_TIME);
            double posPrice  = PositionGetDouble(POSITION_PRICE_OPEN);

            if(firstTime == 0 || posTime < firstTime)
            {
               firstTime = posTime;
               firstPrice = posPrice;
            }
         }
      }
   }

   return firstPrice;
}
  
double 首单空价格()
{
   double firstPrice = 0;
   datetime firstTime = 0;

   int t = PositionsTotal();
   for(int i = t - 1; i >= 0; i--)
   {
      if(PositionGetTicket(i) > 0)
      {
         if(PositionGetString(POSITION_SYMBOL) == Symbol() &&
            PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_SELL &&
            PositionGetInteger(POSITION_MAGIC) == magic)
         {
            datetime posTime = (datetime)PositionGetInteger(POSITION_TIME);
            double posPrice  = PositionGetDouble(POSITION_PRICE_OPEN);

            if(firstTime == 0 || posTime < firstTime)
            {
               firstTime = posTime;
               firstPrice = posPrice;
            }
         }
      }
   }

   return firstPrice;
}
 
 
  
double 挂多价格()
{
   return 获取挂单价格(ORDER_TYPE_BUY_STOP, Symbol(), magic);
}


//+------------------------------------------------------------------+


bool 修多(string symbol, double newStopLoss, ulong magicNumber = 0)
{
   bool result = true;
   int totalPositions = PositionsTotal();
   
   for(int i = totalPositions-1; i >= 0; i--)
   {
      // 选择仓位
      ulong positionTicket=PositionGetTicket(i);
      if(positionTicket!=0 && PositionSelectByTicket(positionTicket))
      {
         // 获取仓位属性
         ulong positionMagic = PositionGetInteger(POSITION_MAGIC);
         string positionSymbol = PositionGetString(POSITION_SYMBOL);
         ENUM_POSITION_TYPE positionType = (ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
         
         // 检查是否为目标多单
         if(positionSymbol == symbol && 
            positionType == POSITION_TYPE_BUY &&
            (magicNumber == 0 || positionMagic == magicNumber))
         {
            // 获取当前止损和止盈
            double currentStopLoss = PositionGetDouble(POSITION_SL);
            double currentTakeProfit = PositionGetDouble(POSITION_TP);

            // 统一按品种最小价格跳动对齐，避免浮点尾差导致重复提交同一止损。
            int priceDigits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
            double tickSize = SymbolInfoDouble(symbol, SYMBOL_TRADE_TICK_SIZE);
            if(tickSize <= 0.0)
               tickSize = SymbolInfoDouble(symbol, SYMBOL_POINT);
            newStopLoss = NormalizeDouble(MathRound(newStopLoss / tickSize) * tickSize, priceDigits);
            double normalizedCurrentStop = NormalizeDouble(MathRound(currentStopLoss / tickSize) * tickSize, priceDigits);
            
            // 如果新止损与当前止损相同，跳过修改
            if(currentStopLoss > 0.0 && MathAbs(newStopLoss - normalizedCurrentStop) <= tickSize / 2.0)
               continue;
            
            // 准备交易请求
            
            if(newStopLoss>=currentStopLoss){
            if(!交易请求允许重试(positionTicket,(int)TRADE_ACTION_SLTP))
               continue;
            // 发送前再次确认持仓仍存在，避免对已平仓ticket发送无效请求。
            if(!PositionSelectByTicket(positionTicket))
               continue;
            MqlTradeRequest request;
            MqlTradeResult tradeResult;
            ZeroMemory(request);
            ZeroMemory(tradeResult);
            
            request.action = TRADE_ACTION_SLTP;
            request.position = positionTicket;
            request.symbol = symbol;
            request.sl = newStopLoss;          // 修改止损
            request.tp = currentTakeProfit;    // 保持止盈不变
            request.magic = positionMagic;
            
            // 发送修改请求
            ResetLastError();
            bool sent=OrderSend(request, tradeResult);
            if(!sent || tradeResult.retcode!=TRADE_RETCODE_DONE)
            {
               交易请求记录失败(positionTicket,(int)TRADE_ACTION_SLTP,30);
               Print("修改多单止损失败! 订单: ", request.position, 
                     ", retcode: ",tradeResult.retcode,
                     ", 错误: ", GetLastError(), 
                     ", 当前止损: ", currentStopLoss, 
                     ", 新止损: ", newStopLoss,
                     "；30秒内不重复提交");
               result=false;
            }
            else
               交易请求清除退避(positionTicket,(int)TRADE_ACTION_SLTP);
          }
         }
      }
   }
   
   return result;
}
bool 修空(string symbol, double newStopLoss, ulong magicNumber = 0)
{
   bool result = true;
   int totalPositions = PositionsTotal();
   
   for(int i = totalPositions-1; i >= 0; i--)
   {
      // 选择仓位
      ulong positionTicket=PositionGetTicket(i);
      if(positionTicket!=0 && PositionSelectByTicket(positionTicket))
      {
         // 获取仓位属性
         ulong positionMagic = PositionGetInteger(POSITION_MAGIC);
         string positionSymbol = PositionGetString(POSITION_SYMBOL);
         ENUM_POSITION_TYPE positionType = (ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
         
         // 检查是否为目标多单
         if(positionSymbol == symbol && 
            positionType == POSITION_TYPE_SELL &&
            (magicNumber == 0 || positionMagic == magicNumber))
         {
            // 获取当前止损和止盈
            double currentStopLoss = PositionGetDouble(POSITION_SL);
            double currentTakeProfit = PositionGetDouble(POSITION_TP);

            // 统一按品种最小价格跳动对齐，并跳过与当前值相同的止损。
            // 原逻辑在空单路径缺少此保护，会在每个 tick 重复提交相同价格并触发 4756。
            int priceDigits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
            double tickSize = SymbolInfoDouble(symbol, SYMBOL_TRADE_TICK_SIZE);
            if(tickSize <= 0.0)
               tickSize = SymbolInfoDouble(symbol, SYMBOL_POINT);
            newStopLoss = NormalizeDouble(MathRound(newStopLoss / tickSize) * tickSize, priceDigits);
            double normalizedCurrentStop = NormalizeDouble(MathRound(currentStopLoss / tickSize) * tickSize, priceDigits);
            if(currentStopLoss > 0.0 && MathAbs(newStopLoss - normalizedCurrentStop) <= tickSize / 2.0)
               continue;

            // 准备交易请求
            
            if(newStopLoss<=currentStopLoss||currentStopLoss==0){
            if(!交易请求允许重试(positionTicket,(int)TRADE_ACTION_SLTP))
               continue;
            if(!PositionSelectByTicket(positionTicket))
               continue;
            MqlTradeRequest request;
            MqlTradeResult tradeResult;
            ZeroMemory(request);
            ZeroMemory(tradeResult);
            
            request.action = TRADE_ACTION_SLTP;
            request.position = positionTicket;
            request.symbol = symbol;
            request.sl = newStopLoss;          // 修改止损
            request.tp = currentTakeProfit;    // 保持止盈不变
            request.magic = positionMagic;
            
            // 发送修改请求
            ResetLastError();
            bool sent=OrderSend(request, tradeResult);
            if(!sent || tradeResult.retcode!=TRADE_RETCODE_DONE)
            {
               交易请求记录失败(positionTicket,(int)TRADE_ACTION_SLTP,30);
               Print("修改空单止损失败! 订单: ", request.position, 
                     ", retcode: ",tradeResult.retcode,
                     ", 错误: ", GetLastError(), 
                     ", 当前止损: ", currentStopLoss, 
                     ", 新止损: ", newStopLoss,
                     "；30秒内不重复提交");
               result=false;
            }
            else
               交易请求清除退避(positionTicket,(int)TRADE_ACTION_SLTP);
          }
         }
      }
   }
   
   return result;
}


//| 函数：获取最近持仓单的开仓时间                                      |
//| 参数：SymbolX - 交易品种，如Symbol()，"-1"表示不筛选               |
//|       PositionTypeX - 持仓类型，0=多单(POSITION_TYPE_BUY),         |
//|                         1=空单(POSITION_TYPE_SELL), -1=不筛选      |
//|       MagicX - 魔术码，指定EA的魔术码                              |
//| 返回：最近持仓单的开仓时间，未找到返回0                             |
datetime LastPositionOpenTime(string SymbolX, int PositionTypeX, int MagicX)
{
    datetime recentTime = 0;
    
    // 遍历所有持仓
    for(int i = PositionsTotal() - 1; i >= 0; i--)
    {
        ulong positionTicket = PositionGetTicket(i);
        if(positionTicket > 0)
        {
            // 获取持仓信息
            string symbol      = PositionGetString(POSITION_SYMBOL);
            long magicNumber  = PositionGetInteger(POSITION_MAGIC);
            int type          = (int)PositionGetInteger(POSITION_TYPE);
            datetime openTime = (datetime)PositionGetInteger(POSITION_TIME);
            
            // 筛选条件：品种、类型、魔术码
            bool symbolCheck = (SymbolX == "-1" || symbol == SymbolX);
            bool typeCheck   = (PositionTypeX == -1 || type == PositionTypeX);
            bool magicCheck  = (MagicX == -1 || magicNumber == MagicX);
            
            if(symbolCheck && typeCheck && magicCheck)
            {
                // 更新最近时间
                if(openTime > recentTime)
                    recentTime = openTime;
            }
        }
    }
    
    return recentTime;
}





    double 空单最低价格()
 {    double 价格;
   价格=空单最高价格();
       double openprice=0;
      double opentime=0;
     double openlots=0;
     double opensl=0;
     double opentp=0;
      int ticket=0;
      int t=PositionsTotal(); 
      for(int i=t-1;i>=0;i--)
        {
          if(PositionGetTicket(i)>0)
           { 
             if(PositionGetString(POSITION_SYMBOL)==Symbol() && PositionGetInteger(POSITION_TYPE)==POSITION_TYPE_SELL) 
              {
              
              
                 {
                   if(PositionGetInteger(POSITION_MAGIC)==magic)
                    {
                    
                    if (价格>PositionGetDouble(POSITION_PRICE_OPEN))
                       价格=PositionGetDouble(POSITION_PRICE_OPEN);
                       
                      // break;
                    }
                 }
              }
           }
        }
      return(价格);
 }

  
  
  
  datetime GetLastCloseTime(ulong magicNumber = 0, string symbol = "")
{
    datetime closeTime = 0;
    string selectedSymbol = (symbol == "") ? _Symbol : symbol;

    // 选择过去7天的历史记录，可根据需要调整
    datetime end = TimeCurrent();
    datetime start = end - 7 * 24 * 60 * 60;
    if(!HistorySelect(start, end))
    {
        Print("HistorySelect failed. Error: ", GetLastError());
        return 0;
    }

    int totalDeals = HistoryDealsTotal();
    for(int i = totalDeals - 1; i >= 0; i--)
    {
        ulong dealTicket = HistoryDealGetTicket(i);
        if(dealTicket == 0) continue;

        // 检查魔术码
        if(magicNumber != 0)
        {
            ulong dealMagic = HistoryDealGetInteger(dealTicket, DEAL_MAGIC);
            if(dealMagic != magicNumber) continue;
        }

        // 检查交易品种
        string dealSymbol = HistoryDealGetString(dealTicket, DEAL_SYMBOL);
        if(dealSymbol != selectedSymbol) continue;

        // 检查成交类型：出场 (DEAL_ENTRY_OUT)
        long dealEntry = HistoryDealGetInteger(dealTicket, DEAL_ENTRY);
        if(dealEntry == DEAL_ENTRY_OUT)
        {
            closeTime = (datetime)HistoryDealGetInteger(dealTicket, DEAL_TIME);
            break; // 找到最近一条就退出
        }
    }
    return closeTime;
}



//input ENUM_TIMEFRAMES RSI时间周期 =0;
//input  int  RSI周期=14;
// 获取多时间周期的RSI值
double GetRSIMultiTimeframe(ENUM_TIMEFRAMES tf, int shift = 0)
{
    int handle = iRSI(_Symbol, tf, RSI周期, PRICE_CLOSE);
    if(handle == INVALID_HANDLE) return -1;
    
    double buffer[];
    ArraySetAsSeries(buffer, true);
    double result = -1;
    
    if(CopyBuffer(handle, 0, shift, 1, buffer) > 0) {
        result = NormalizeDouble(buffer[0], 2);
    }
    
    IndicatorRelease(handle);
    return result;
}


void Debug首单多()
{
   datetime 当前K线时间 = iTime(Symbol(), PERIOD_CURRENT, 0);
   if(DebugBuyBarTime == 当前K线时间)
      return;
   DebugBuyBarTime = 当前K线时间;

   double rsi值 = GetRSIMultiTimeframe(RSI时间周期,1);

   double m30bandsup[], m30bandsmid[];
   int macd调试1 = MACD(m30bandsup, m30bandsmid, 4, Symbol(), macd时间周期, 快速EMA, 慢速EMA, MACDSMA, PRICE_CLOSE);

   double xiaom30bandsup[], xiaom30bandsmid[];
   int macd调试2 = MACD(xiaom30bandsup, xiaom30bandsmid, 4, Symbol(), macd时间周期, 快速EMA, 慢速EMA, MACDSMA, PRICE_CLOSE);

   if(macd调试1 < 3 || macd调试2 < 3 || ArraySize(m30bandsup) < 3 || ArraySize(xiaom30bandsmid) < 3)
      return;

   double 柱体  = m30bandsup[1];          // MACD柱体[1]
   double 柱体2 = m30bandsup[2];          // MACD柱体[2]
   double 线    = xiaom30bandsmid[1];     // DIF[1]
   double 线2   = xiaom30bandsmid[2];     // DIF[2]
   double DEA   = 线  - 柱体  / 2.0;      // 反推 DEA[1]
   double DEA2  = 线2 - 柱体2 / 2.0;      // 反推 DEA[2]

   int 多单状态 = 0;
   if(rsi值 > 高阈值 && 柱体 < 柱体2)
      多单状态 = 1;

   double 收盘价 = iClose(Symbol(), 趋势开仓时间周期, 1);
   double 开仓均线=0.0,方向均线=0.0;
   int 开仓趋势方向=0,方向趋势方向=0;
   if(!GetSuperTrendState(superTrendHandle_开仓,1,开仓均线,开仓趋势方向) ||
      !GetSuperTrendState(superTrendHandle_方向,1,方向均线,方向趋势方向))
      return;
   double 方向收盘价 = iClose(Symbol(), 趋势方向时间周期, 1);
   datetime 最近平仓时间 = GetLastCloseTime(magic);
   int 冷却BarShift = iBarShift(Symbol(), PERIOD_CURRENT, 最近平仓时间);

   bool c1  = (收盘价 - 开仓均线 >= 均线之上多少点下多单 * Point());
   bool c2  = (danshu(Symbol(), POSITION_TYPE_BUY, magic) == 0);
   bool c3  = (做单选择 == 0 || 做单选择 == 2);
   bool c4  = (ObjectGetInteger(0, "挂单", OBJPROP_STATE) == 0);
   bool c5  = (多运行 == 0);
   bool c6  = (柱体 > 0);
   bool c7  = (线 > 0);
   bool c8  = (开仓趋势方向 > 0);
   bool c9  = (方向趋势方向 > 0);
   bool c10 = (ObjectGetInteger(0, "首多", OBJPROP_STATE) == 0);
   bool c11 = (冷却BarShift > 0);
   bool c12 = (多单状态 == 0);

   Print("【BUY首单调试】",
         " c1趋势线距离=", c1,
         " c2无多单=", c2,
         " c3方向允许=", c3,
         " c4挂单按钮=", c4,
         " c5多运行=", c5,
         " c6柱体>0=", c6,
         " c7DIF>0=", c7,
         " c8开仓趋势向上=", c8,
         " c9方向趋势向上=", c9,
         " c10首多按钮=", c10,
         " c11冷却通过=", c11,
         " c12多单状态=", c12);

   Print("【BUY首单数值】",
      " 收盘价=", DoubleToString(收盘价, Digits()),
      " 开仓趋势线=", DoubleToString(开仓均线, Digits()),
      " 差值点数=", DoubleToString((收盘价 - 开仓均线) / Point(), 1),
      " 需要点数=", 均线之上多少点下多单,
      " 方向收盘价=", DoubleToString(方向收盘价, Digits()),
      " 方向趋势线=", DoubleToString(方向均线, Digits()),
      " RSI=", DoubleToString(rsi值, 2),
      " MACD柱体=", DoubleToString(柱体, 6),
      " MACD柱体2=", DoubleToString(柱体2, 6),
      " DIF=", DoubleToString(线, 6),
      " DEA=", DoubleToString(DEA, 6),
      " DIF2=", DoubleToString(线2, 6),
      " DEA2=", DoubleToString(DEA2, 6),
      " 最近平仓时间=", TimeToString(最近平仓时间, TIME_DATE|TIME_SECONDS),
      " 冷却BarShift=", 冷却BarShift,
      " 多单状态值=", 多单状态,
      " 多运行值=", 多运行);
}

void Debug首单空()
{
   datetime 当前K线时间 = iTime(Symbol(), PERIOD_CURRENT, 0);
   if(DebugSellBarTime == 当前K线时间)
      return;
   DebugSellBarTime = 当前K线时间;

   double rsi值 = GetRSIMultiTimeframe(RSI时间周期,1);

   double m30bandsup[], m30bandsmid[];
   int macd调试1 = MACD(m30bandsup, m30bandsmid, 4, Symbol(), macd时间周期, 快速EMA, 慢速EMA, MACDSMA, PRICE_CLOSE);

   double xiaom30bandsup[], xiaom30bandsmid[];
   int macd调试2 = MACD(xiaom30bandsup, xiaom30bandsmid, 4, Symbol(), macd时间周期, 快速EMA, 慢速EMA, MACDSMA, PRICE_CLOSE);

   if(macd调试1 < 3 || macd调试2 < 3 || ArraySize(m30bandsup) < 3 || ArraySize(xiaom30bandsmid) < 3)
      return;

   double 柱体  = m30bandsup[1];          // MACD柱体[1]
   double 柱体2 = m30bandsup[2];          // MACD柱体[2]
   double 线    = xiaom30bandsmid[1];     // DIF[1]
   double 线2   = xiaom30bandsmid[2];     // DIF[2]
   double DEA   = 线  - 柱体  / 2.0;      // 反推 DEA[1]
   double DEA2  = 线2 - 柱体2 / 2.0;      // 反推 DEA[2]

   int 空单状态 = 0;
   if(rsi值 < 低阈值 && 柱体 > 柱体2)
      空单状态 = 1;

   double 收盘价 = iClose(Symbol(), 空头趋势开仓时间周期, 1);
   double 开仓均线=0.0,方向均线=0.0;
   int 开仓趋势方向=0,方向趋势方向=0;
   if(!GetSuperTrendState(superTrendHandle_空头开仓,1,开仓均线,开仓趋势方向) ||
      !GetSuperTrendState(superTrendHandle_空头方向,1,方向均线,方向趋势方向))
      return;
   double 方向收盘价 = iClose(Symbol(), 空头趋势方向时间周期, 1);
   datetime 最近平仓时间 = GetLastCloseTime(magic);
   int 冷却BarShift = iBarShift(Symbol(), PERIOD_CURRENT, 最近平仓时间);

   bool c1  = (开仓均线 - 收盘价 >= 均线之下多少点下空单 * Point());
   bool c2  = (danshu(Symbol(), POSITION_TYPE_SELL, magic) == 0);
   bool c3  = (做单选择 == 1 || 做单选择 == 2);
   bool c4  = (ObjectGetInteger(0, "挂单", OBJPROP_STATE) == 0);
   bool c5  = (空运行 == 0);
   bool c6  = (柱体 < 0);
   bool c7  = (线 < 0);
   bool c8  = (方向趋势方向 < 0 && 开仓趋势方向 < 0);
   bool c9  = (ObjectGetInteger(0, "首空", OBJPROP_STATE) == 0);
   bool c10 = (冷却BarShift > 0);
   bool c11 = (空单状态 == 0);

   Print("【SELL首单调试】",
         " c1趋势线距离=", c1,
         " c2无空单=", c2,
         " c3方向允许=", c3,
         " c4挂单按钮=", c4,
         " c5空运行=", c5,
         " c6柱体<0=", c6,
         " c7DIF<0=", c7,
         " c8双趋势向下=", c8,
         " c9首空按钮=", c9,
         " c10冷却通过=", c10,
         " c11空单状态=", c11);

   Print("【SELL首单数值】",
      " 收盘价=", DoubleToString(收盘价, Digits()),
      " 开仓趋势线=", DoubleToString(开仓均线, Digits()),
      " 差值点数=", DoubleToString((开仓均线 - 收盘价) / Point(), 1),
      " 需要点数=", 均线之下多少点下空单,
      " 方向收盘价=", DoubleToString(方向收盘价, Digits()),
      " 方向趋势线=", DoubleToString(方向均线, Digits()),
      " RSI=", DoubleToString(rsi值, 2),
      " MACD柱体=", DoubleToString(柱体, 6),
      " MACD柱体2=", DoubleToString(柱体2, 6),
      " DIF=", DoubleToString(线, 6),
      " DEA=", DoubleToString(DEA, 6),
      " DIF2=", DoubleToString(线2, 6),
      " DEA2=", DoubleToString(DEA2, 6),
      " 最近平仓时间=", TimeToString(最近平仓时间, TIME_DATE|TIME_SECONDS),
      " 冷却BarShift=", 冷却BarShift,
      " 空单状态值=", 空单状态,
      " 空运行值=", 空运行);
}


