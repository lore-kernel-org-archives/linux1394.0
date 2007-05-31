Message-ID: <465E89EE.5050909@s5r6.in-berlin.de>
Date: Thu, 31 May 2007 10:40:14 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Disabing cycle master on OHCI adapters
References: <465E7407.8010009@joow.be>
In-Reply-To: <465E7407.8010009@joow.be>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net

Pieter Palmers wrote:
[...]
> it would be nice to have some userspace control 
> over this. In the case of FireWire audio devices you usually want the 
> device to be the cycle master, as that eases sync a lot. The problem is 
> that there is no definite way to force a certain node into 
> cycle-masterness AFAIK.

The old stack's IRM code (and I guess the new stack's BM code too) just
force the local node to become root node and thus cycle master if the
current root node lacks cycle master capability.  The old stack allows
to switch IRM functionality off when ieee1394 is loaded, but always
enables cycle master capability --- and cycle master activity too, if
the local node is root node.  (A cycle master capable node starts to act
as cycle master only under certain conditions, as per the bus management
rules in IEEE 1394a.)

> So being able to turn of the capability of the host could be a solution.

There are some ways to let userspace change this behavior.  First, what
is it that userspace should control: cycle master capability, or cycle
master activity?  When do we want to change behavior: when the drivers
are loaded, or arbitrarily at run time?  How to control it: by a sysfs
attribute, by a module load parameter (which would also be visible as
sysfs attribute if the drivers were built modular), or via the character
device file?

However, maybe its not really the cycle master functionality that you
want to control but rather the IRM/BM behavior...?
-- 
Stefan Richter
-=====-=-=== -=-= =====
http://arcgraph.de/sr/



