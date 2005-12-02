Message-ID: <43906957.4090408@yahoo.com>
From: Will Dormann <wdormann@yahoo.com>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: resume remote ports when starting a host
References: <43887CB2.2030305@s5r6.in-berlin.de>
In-Reply-To: <43887CB2.2030305@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec  2 07:34:11 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> I wrote:
>
>> After initializing an IEEE 1394 host, broadcast a resume packet.  This
>> makes
>> remote nodes visible which suspended their ports while the host was down.
>> Such nodes had to be unplugged and replugged in order to be recognized.
>
>
> Will, could you confirm that this patch fixes recognition of the
> Motorola 6200? Although I based the patch on Linux 2.6.14, it should
> apply to older kernels too.


Hi Stefan,

Unfortunately, I haven't had the chance to test your patch yet.  If you
are still interested, I may be able to get to it this weekend.

I have noticed one strange thing, though.   Aside from going into
suspend when the computer is turned off or restarted (which happens
every time), the firewire seems to go into suspend mode at other
seemingly random times, too.   I haven't been able to correlate this
suspend with any cause, though.   Sometimes it will go a few days,
sometimes it will happen once a day.

Here are relevant log entries:

Dec  1 22:30:10 [kernel] saa7115: decoder enable output

Dec  1 22:56:50 [kernel] ieee1394: Node suspended: ID:BUS[0-02:1023]
GUID[000f9ffffe0c4af1]
Dec  1 23:00:10 [kernel] saa7115: decoder set picture bright=127
contrast=63 saturation=63 hue=0


Nov 30 02:30:08 [kernel] saa7115: decoder enable output

Nov 30 19:54:26 [kernel] ieee1394: Node suspended: ID:BUS[0-02:1023]
GUID[000f9ffffe0c4af1]
Nov 30 21:58:11 [kernel] saa7115: decoder set picture bright=127
contrast=63 saturation=63 hue=0


I don't suppose your patch would address this problem, would it?

I think it's more of a case of a misbehaving firewire device, rather
than an issue with the linux firewire driver.

As a workaround I suppose I could either add the "echo p 0x003c0000 |
1394commander" command before my channel change command (so that each
time I change channels it makes sure the cable box is awake.   Or maybe
monitor the system log for the suspend line, and then send the resume
signal when that happens.    Either way seems like a major hack, but as
long as it works I'll be happy.

Any ideas?

Thanks!
-WD



