From: Bernhard Kaindl <bk@suse.de>
Subject: Re: configuring firewire card as network cards
In-Reply-To: <58947BF70C126F4A816CAFF58EF069D42AB674@XY01EX22.xy01.xyratex.com>
Message-ID: <Pine.LNX.4.64.0605091706140.24915@jbgna.fhfr.qr>
References: <58947BF70C126F4A816CAFF58EF069D42AB674@XY01EX22.xy01.xyratex.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May  9 08:12:01 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nd Ngoka <Nd_Ngoka@xyratex.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 9 May 2006, Nd Ngoka wrote:
> Hi,
> I have two systems which each have a firewire card, running mandrake
> 10.0 (kernel 2.6.10).

You could try a a recent kernel such as 2.6.16 (at least), 2.6.10
is quite old already and losts of firewire fixes have been added
to mainline since the 2.6.10 days.

Note: Due to extensive (e.g. hotplug -> new udev API) development
between 2.6.10 and 2.6.16, there some chance that a distro which
was designed for 2.6.10 will still boot properly with 2.6.16.

--
Bernhard Kaindl
http://opensuse.org (based on 2.6.16)



