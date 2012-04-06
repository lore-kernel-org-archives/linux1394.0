Date: Fri, 6 Apr 2012 09:49:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <20120406094945.3458772d@stein>
In-Reply-To: <4F7ACD74.8000206@free-h.org>
References: <4F7ACD74.8000206@free-h.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Anael <anael@free-h.org>
Cc: Ming Lei <ming.lei@canonical.com>, linux1394-devel@lists.sf.net

On Apr 03 Anael wrote:
> I use Ubuntu 10.10 on a laptop dell latitude e5520.
> When I take to hibernate the computer, and then I reboot it, appears an 
> error :
> > firewire_ohci : Register access failure - please notify 
> > linux1394-devel@lists.sf.net
> 
> uname -a  :
> > Linux Anael-Ubuntu-IUT 3.0.0-17-generic-pae #30-Ubuntu SMP Thu Mar 8 
> > 17:53:35 UTC 2012 i686 i686 i386 GNU/Linux
> 
> I attach to the email a cat of the syslog on the reboot time of the 
> machine (going out of hibernation).
> 
> What could I do in order to help you to debug this problem ?

Thank you for the report.  There were also some other in the recent past,
and for some this "register access failure" condition coincided with ---
or caused --- inability to resume from PM suspend or a kernel crash.

A few days agou I posted a kernel patch a few days ago which extents
detection of this condition and adds error handling for it where possible:
http://marc.info/?t=133332135700002
But the patch has not been tested yet with an affected controller since I
don't have one of the primarily affected ones.

Since you are using Ubuntu, perhaps Ming Lei could give you directions how
to apply the patch or where to get a kernel with the patch so that you
could test it.  Would be good if you could find out for us whether the
patch gets your laptop working without that failure throughout multiple
suspend--resume cycles.
-- 
Stefan Richter
-=====-===-- -=-- --==-
http://arcgraph.de/sr/

