Subject: Re: PATCH: GASP back port to 2.4 branch
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030308010000.A17881@morpheus>
References: <1047079977.17412.332.camel@stevek>
	 <20030307224347.A15558@morpheus> <20030308040937.GC4435@phunnypharm.org>
	 <20030308001546.A17043@morpheus> <20030308052951.GD4435@phunnypharm.org>
	 <20030308010000.A17881@morpheus>
Message-Id: <1047108469.1041.10.camel@titanium>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar  7 23:28:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Ben Collins <bcollins@debian.org>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, dan@dennedy.org

Dan,
I just did a quick inspection of the code and I think line 794 is the
source of your bug.

This is the current line:
	ud = list_entry(lh, struct unit_directory, node_list);
This what I think it should be:
	ud = list_entry(lh, struct unit_directory, driver_list);


I think that line 862 has the same problem.

I could be wrong about this, but other places that do similar
list_entry()'s go with driver_list rather than node_list. 

Hope this helps.

On Fri, 2003-03-07 at 22:00, Dan Maas wrote:
> I applied Steve's patch to the linux-2.4 branch.
> 
> *however* I am still seeing at least one crash. (this appears to be
> unrelated to Steve's patch, it was probably introduced earlier).
> 
> When I unloaded ohci1394.o I got an OOPS on line 796 of nodemgr.c
> (in nodemgr_free_unit_directories()):
> 
> if (ud->driver && ud->driver->disconnect)
> 	ud->driver->disconnect(ud);
> 
> ud->driver was not NULL, but it was pointing to an invalid block of
> memory, so the access to ud->driver->disconnect caused an OOPS.
> 
> Does this ring a bell for anyone?
> 
> Regards,
> Dan
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Etnus, makers of TotalView, The debugger 
> for complex code. Debugging C/C++ programs can leave you feeling lost and 
> disoriented. TotalView can help you find your way. Available on major UNIX 
> and Linux platforms. Try it free. www.etnus.com
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
-- 
Steve Kinneberg <kberg@pobox.com>




