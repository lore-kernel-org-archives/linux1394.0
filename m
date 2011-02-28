Message-ID: <4D6B4D84.3050505@ladisch.de>
Date: Mon, 28 Feb 2011 08:23:48 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [FFADO-user] DICE and FFADO with Juju
References: <4D5AA7CC.6000706@weiss.ch>	<20110215210246.10d46811@stein>	<4D5EA630.109@weiss.ch>	<20110221154817.5bb384c1@stein>	<4D660F54.400@ladisch.de>	<4D6679A8.10200@ladisch.de>	<4D675EC6.7060300@ladisch.de>	<4D67C9FB.7010102@weiss.ch>
	<20110225201257.072eb755@stein>
In-Reply-To: <20110225201257.072eb755@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, "ffado-devel@lists.sourceforge.net" <ffado-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Clemens, is the start_on_cycle patch still applicable?

All three patches (firewire: ohci: prevent starting of iso contexts with
empty queue; [libraw1394] fix start_on_cycle on firewire-core;
[libraw1394] do not delay iso packet queueing) are bugfixes and should
be applied, but the OHCI patch is not important (I got that unreported
error only with some unknown older version of libraw1394 and/or FFADO).


Regards,
Clemens



