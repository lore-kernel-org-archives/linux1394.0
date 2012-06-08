Message-ID: <4FD23D8E.6060600@bouwens.org>
Date: Fri, 08 Jun 2012 19:59:42 +0200
From: Bram Bouwens <bram@bouwens.org>
MIME-Version: 1.0
Subject: Re: Firewire cameras "disappear" on log out?
References: <loom.20120608T160333-743@post.gmane.org>
	<4FD20F64.6000804@ladisch.de>
In-Reply-To: <4FD20F64.6000804@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On 06/08/2012 04:42 PM, Clemens Ladisch wrote:
> Bram Bouwens wrote:
>> We have set up an experimental situation with 2 firewire cameras on a Linux box.
>> They do work, both with coriander and our measurement program. But when the
>> user is logged out from the (X) console, they disappear, i.e. the /dev/fw1 and 2
>> are no longer there. Also firecontrol only sees 1 node on the bus.
>
> It's possible that some 'smart' tool determines that you no longer need these
> devices and powers them down.
>
> I have no clue which tool this could be.  Are you using udev? systemd? Which
> desktop environment?

udev is running, systemd is not, desktop environment is gnome.
Maybe NetworkManager is interfering, as firewire is a kind of network too.
Or gnome-power-manager?

Bram



