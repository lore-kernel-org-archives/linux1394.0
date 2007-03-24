Message-ID: <4605B54A.60801@s5r6.in-berlin.de>
Date: Sun, 25 Mar 2007 00:33:30 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Add phy register defines.
References: <4603FF22.7090603@adaptivecode.com>
	<59ad55d30703231002w32a36a7bi7f3755d9240a9cd7@mail.gmail.com>
In-Reply-To: <59ad55d30703231002w32a36a7bi7f3755d9240a9cd7@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Marc Butler <marc@adaptivecode.com>, linux1394-devel@lists.sourceforge.net

Kristian Høgsberg wrote:
> Looks good to me, it actually makes it good deal more readable.
> 
> On 3/23/07, Marc Butler <marc@adaptivecode.com> wrote:
>> Subject: Signed-off-by: Marc Butler <marc@adaptivecode.com>
>> ---
>>   drivers/firewire/fw-card.c        |   13 +++++++++----
>>   drivers/firewire/fw-transaction.h |    6 ++++++
>>   2 files changed, 15 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/firewire/fw-card.c b/drivers/firewire/fw-card.c
>> index d929eb6..89ebca2 100644
>> --- a/drivers/firewire/fw-card.c
>> +++ b/drivers/firewire/fw-card.c
>> @@ -395,9 +395,9 @@ fw_card_add(struct fw_card *card,
>>         card->link_speed = link_speed;
>>         card->guid = guid;
>>
>> -       /* FIXME: add #define's for phy registers. */
>>         /* Activate link_on bit and contender bit in our self ID
>> packets.*/
>> -       if (card->driver->update_phy_reg(card, 4, 0, 0x80 | 0x40) < 0)
>> +       if (card->driver->update_phy_reg(card, 4, 0,
>> +                                        PHY_LINK_ACTIVE |
>> PHY_CONTENDER) < 0)
>>                 return -EIO;
>>
>>         /* The subsystem grabs a reference when the card is added and
>> @@ -483,7 +483,8 @@ static struct fw_card_driver dummy_drive
>>   void
>>   fw_core_remove_card(struct fw_card *card)
>>   {
>> -       card->driver->update_phy_reg(card, 4, 0x80 | 0x40, 0);
>> +       card->driver->update_phy_reg(card, 4,
>> +                                    PHY_LINK_ACTIVE | PHY_CONTENDER, 0);
>>         fw_core_initiate_bus_reset(card, 1);
>>
>>         down_write(&fw_bus_type.subsys.rwsem);
>> @@ -531,6 +532,10 @@ EXPORT_SYMBOL(fw_card_put);
>>   int
>>   fw_core_initiate_bus_reset(struct fw_card *card, int short_reset)
>>   {
>> -       return card->driver->update_phy_reg(card, short_reset ? 5 : 1,
>> 0, 0x40);
>> +       int reg = short_reset ? 5 : 1;
>> +       /* The following values happen to be the same bit. However be
>> +        * explicit for clarity. */
>> +       int bit = short_reset ? PHY_BUS_SHORT_RESET : PHY_BUS_RESET;
> 
> I'd add a blank line here.
> 
>> +       return card->driver->update_phy_reg(card, reg, 0, bit);
>>   }

Committed to linux1394-2.6.git with the blank line.

What's strange is that the size of the object file shrunk.
Before:
-rw-r--r-- 1 stefan users 42446 Mar 24 23:19 drivers/firewire/fw-core.ko
After:
-rw-r--r-- 1 stefan users 42382 Mar 24 23:21 drivers/firewire/fw-core.ko

This is caused by pulling the "short_reset ? 5 : 1" out of the function
call into a local variable. I'm having gcc 4.1.1 (Gentoo 4.1.1-r3) here,
CONFIG_X86_32=y, CONFIG_MCORE2=y, CONFIG_CC_OPTIMIZE_FOR_SIZE=n.

BTW, I'd call the constants PHY_REG_LCTRL, PHY_REG_CONTENDER,
PHY_REG_IBR, and PHY_REG_ISBR, would define them in fw-card.c, and would
omit the comment about explicit coding if I was in your shoes. But I'm
not. :-)
-- 
Stefan Richter
-=====-=-=== --== ==--=
http://arcgraph.de/sr/



