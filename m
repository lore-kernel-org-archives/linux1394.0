From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 5/7] ieee1394: remove version strings
Message-ID: <20051102205542.GQ3214@conscoop.ottawa.on.ca>
References: <200510312123.j9VLNoWZ001470@einhorn.in-berlin.de> <200510312030.46571.dan@dennedy.org>
Mime-Version: 1.0
In-Reply-To: <200510312030.46571.dan@dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  2 12:57:22 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org, scjody@modernduck.com

What happened to your To: line?  Restoring Cc: list...

On Mon, Oct 31, 2005 at 08:30:46PM -0800, Dan Dennedy wrote:
> On Monday 31 October 2005 01:22 pm, Stefan Richter wrote:
> > Remove version strings from eth1394, ohci1394, sbp2.
> > Their version information is not trustworthy.
> 
> Can you explain this more? I have used them in the past and found them very 
> helpful (particularly in ohci1394). Is it because our svn is not being used 
> reliably any longer and differences between our tree and a kernel's?

I've never found them to be reliable, for example the common case of
changes being made to Linus's tree without going through this list (e.g.
as part of a larger cleanup to drivers/) breaks them.  I'd rather know
where people got a kernel and what they did to it (e.g. 2.6.13-rc4 from
Linus plus Stefan's XXXXX patch).

Cheers,
Jody

> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by the JBoss Inc.
> Get Certified Today * Register for a JBoss Training Course
> Free Certification Exam for All Training Attendees Through End of 2005
> Visit http://www.jboss.com/services/certification for more information
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



