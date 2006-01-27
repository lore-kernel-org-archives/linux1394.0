From: Dan Dennedy <dan@dennedy.org>
Subject: Re: [RFC] dynamic minor allocation below ieee1394 major number
References: <1138235156.10202.11.camel@localhost> <43D94139.7010302@s5r6.in-berlin.de>
In-Reply-To: <43D94139.7010302@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200601270944.33161.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 27 09:49:10 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net

On Thursday 26 January 2006 1:38 pm, Stefan Richter wrote:
> Johannes Berg wrote:
> > I thought that on today's systems one
> > doesn't need to have fixed minors any more, but it'd still be useful to
> > use the ieee1394 major number for any firewire related devices (like the
> > mem1394 I'm implementing at the moment). Thus this patch. Please review.
>
> First thought: We don't add IEEE 1394 drivers on a daily basis, so I
> don't see much benefit of dynamic allocation. OTOH, existing 1394
> drivers which use character devices could be converted to create only
> as many devices as necessary instead of a fixed number of devices.

The distros are still not fully caught up on usage of udev to dynamically 
create device files for ieee1394 and the information about how to create them 
manually has been around for a while on more sites than linux1394.org. I just 
think it would be hostile to users to change the minor numbers already in 
usage today. OTOH, I think we can start the process of removing dv1394 now by 
first submitting a deprecation patch. That would soon leave only video1394 
with reserved minors.

-- 
+-DRD-+



