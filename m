Message-ID: <3E15D4D4.2060604@t-online.de>
From: Johannes Deisenhofer <Johannes.Deisenhofer@t-online.de>
MIME-Version: 1.0
Subject: Re: Problems with nForce2 Firewire
References: <3E15B195.9080200@t-online.de>	 <20030103160503.GM10180@hopper.phunnypharm.org>	 <3E15BA58.9010404@t-online.de> <1041614672.19073.104.camel@kino.dennedy.org>
In-Reply-To: <1041614672.19073.104.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan  3 10:23:02 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:
> Another user on -user mailing list with an nforce2 board is reporting
> the exact same problem. The problem is the cancel request received after
> the bus reset halts the SelfID phase and linux1934 ends up with a zero
> nodecount. There is a general problem bus reset and SelfID problem in
> certain combinations of devices and the processing of putting them
> online or offline, and we have not yet been able to solve it.
> 

OK, Thanks a lot.

I've made an entry in the device compatibility database.
I'll wait and see if a solution comes up.

Jo Deisenhofer





