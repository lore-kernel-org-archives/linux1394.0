Message-ID: <XFMail.20030502103518.balazs.konya@quark.lu.se>
MIME-Version: 1.0
In-Reply-To: <20030501162737.GN354@phunnypharm.org>
From: Balazs Konya <balazs.konya@quark.lu.se>
Subject: Re: cat /proc/bus/ieee1394/devices crashes the kernel
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  2 01:37:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

On 01-May-2003 Ben Collins wrote:
>> cat displayes a fraction of the devices files and then the system got
>> frozen:
> 
> As I suspected, your output is exactly 4096 bytes: the size of one
> kernel page. Would you be willing to do some patch cycles with me to fix
> this? I don't have enough devices to cause 4k of output :)

hi,

I am ready to do that just tell me what you need.

Balazs



