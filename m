From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Hard realtime use of linux1394 libraries...
Message-ID: <20041013073529.GB6146@localhost>
References: <1093658780.8987.11.camel@localhost.localdomain> <20040924085304.0841987e.hvilleneuve@cvds.com> <17525.64.6.108.100.1096041410.squirrel@www.dennedy.org> <20040929001232.2faaf045.hugo@hugovil.com> <20041006004025.50067944.hugo@hugovil.com> <1097128768.3676.8.camel@localhost.localdomain> <20041007084837.6a623d44.hugo@hugovil.com> <25881.64.6.108.100.1097254714.squirrel@www.dennedy.org> <20041012084814.04b0dc4e.hvilleneuve@cvds.com> <Pine.LNX.4.60.0410121503410.1508@roble>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.60.0410121503410.1508@roble>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 13 00:36:50 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Herman Bruyninckx <Herman.Bruyninckx@mech.kuleuven.ac.be>
Cc: linux1394-devel@lists.sourceforge.net

Reply to the mail from Herman Bruyninckx (Herman.Bruyninckx@mech.kuleuven.ac.be):

> I'm interested in doing real hard realtime interfacing between a camera and
> a control computer via firewire. The isochronous mode is perfect for that,
> but I cannot find exact information about how to make sure my driver can
> use that mode (exclusively)...
> 
> Are there any people that have some experience to share about realtime use
> of the firewire drivers?


If the only issue would be to avoid concurrent use of one or more threads/processes to the firewire subsystem, I would do: 

- Change permissions on the /dev files to only allow a certain group to access them

- You can then allocate bandwidth and channels and only use the bus if the allocation succeeded. You can get my 
  'unicap' library from http://sf.net/projects/unicap and look at the functions in "1394util.c" to see how to allocate 
  channels and bandwidth.



You should keep in mind that isochronous transmission only has limited capability of error reporting which could be crucial in a 
hard realtime environment. Beside that, ieee1394 should work well for hard realtime apps.

 -Arne



