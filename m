Subject: Re: Please confirm my svn checkout for 2.4
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <200402221812.i1MICqWR017495@einhorn.in-berlin.de>
References: <200402221812.i1MICqWR017495@einhorn.in-berlin.de>
Message-Id: <1077476803.5367.79.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 22 11:15:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: mknecht@controlnet.com, Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Sun, 2004-02-22 at 10:15, Stefan Richter wrote:
> On 19 Feb, Mark Knecht wrote:
> >     1394 on my Gentoo system has been broken for some time and I'd like 
> > to get it working. Please confirm that this is the most appropriate 
> > checkout for me to do. I'm running a 2.4.22 kernel on Gentoo.
> [...]
> > mknecht@Gentoo2 mknecht $ svn co svn://svn.linux1394.org/ieee1394/branches/linux-2.4/ ieee1394
> [...]
> > Checked out revision 1142.
> 
> The checkout is OK but if it is the fix for the brokeness depends
> on the latter.

Stefan,
   I'm sorry. I don't understand your comment.

   I'm running 2.4 kernels on Gentoo. I just want to check out the most
up to date version of whatever the 1394 developers would call a
'production' driver stack. I don't want anything bleeding edge. Just
whatever is up to date and stable for 2.4.

   Was that command correct?

   BTW - that command works from my office Gentoo PC, but it will not
work from my home Gentoo PC. Here's what I'm seeing at home:

mark@Wizard mark $ svn co
svn://svn.linux1394.org/ieee1394/branches/linux-2.4/ ieee1394
svn: Invalid diff stream: insn 1848 has non-positive length
mark@Wizard mark $ 





