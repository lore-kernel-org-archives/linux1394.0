Subject: Re: What happened to raw1394_iso_xmit_init?!?!
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030228183007.A28169@morpheus>
References: <3E5EA4BB.7020507@keyww.com> <20030228010432.A26467@morpheus>
	 <3E5F917C.5090407@keyww.com> <20030228170509.GZ21100@phunnypharm.org>
	 <3E5F98E5.2040303@keyww.com> <1046470590.2042.11.camel@kino.dennedy.org>
	 <20030228183007.A28169@morpheus>
Message-Id: <1046478879.2043.17.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 16:36:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-02-28 at 18:30, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > The current release version of libraw1394 0.9 works on the linux-2.4
> > branch; you just don't get to play with any new features.
> 
> Correct. Libraw will work fine, except if you try to call rawiso it will
> say "ioctl not supported" or something.

Actually, I was referring to the current, stable released version of
libraw1394. It works fine on linux-2.4 branch.

> 
> > You'll have to use a revision of libraw1394 from Subversion prior to
> > the rawiso merge in order to use the Manfred Weihs stuff like
> > configROM modifications and address range-mapping.
> 
> Why is this? Did rawiso break Manfred's code? Or was it just never
> merged into libraw trunk?
> 
No, I stated this based upon the reasoning that libraw1394 from
subversion is not suitable for the linux-2.4 branch because libraw
implements rawiso whereas the ieee1394 linux-2.4 branch does not. 

Does the legacy raw1394 iso receive API work with libraw1394 svn on
linux-2.4 branch? I thought it was rewritten to use rawiso. Otherwise,
then one can use libraw1394 svn given the limitation you described first
above by avoiding usage of the rawiso api.





