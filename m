Message-ID: <XFMail.20030502145734.balazs.konya@quark.lu.se>
MIME-Version: 1.0
In-Reply-To: <20030501181316.GP354@phunnypharm.org>
From: Balazs Konya <balazs.konya@quark.lu.se>
Subject: Re: cat /proc/bus/ieee1394/devices crashes the kernel
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 06:07:15 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On 01-May-2003 Ben Collins wrote:
> On Thu, May 01, 2003 at 05:04:56PM +0200, Balazs Konya wrote:
>> Hello,
>> 
>> I have accidentally bumped into this serious system crash with ieee1394:
>> 
>> Having the firewire modules loaded (ohci1394,ieee1394,sbp2)
>> and running a raid on a couple of external disks via fireware the simple
>> user
>> command 
>> 
>> cat /proc/bus/ieee1394/devices
> 
> Please give the attached patch a try. I haven't tested it, but I am
> pretty sure it will work (don't leave anything important open when you
> run it though :).
> 

tested, works fine.

Balazs



