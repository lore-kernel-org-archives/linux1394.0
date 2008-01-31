From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Firewire command testing
Date: Thu, 31 Jan 2008 17:15:54 -0500
References: <1201804668.3574.2.camel@home-desk>
	<1201817142.3574.11.camel@home-desk>
In-Reply-To: <1201817142.3574.11.camel@home-desk>
MIME-Version: 1.0
Message-Id: <200801311715.55077.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 31 January 2008 05:05:42 pm Sean Bruno wrote:
> On Thu, 2008-01-31 at 10:37 -0800, Sean Bruno wrote:
> > Is there a utility for testing firewire command to a target?  I have a
> > linux box connected to an SBP2 target and I would like to send specific
> > SBP2 commands(target reset, lun reset, task set reset etc...).
> >
> > Sean
>
> Thoughts folks?
>
> I've tried three of the tools listed on
> http://www.linux1394.org/links.php#software and all three fail to
> compile on my Fedora 8 x86_64 box with libraw1394 version
> libraw1394-1.3.0-3.fc8
>
> It appears that firecontrol and gscanbus can't find appropriate symbols
> in my libraries during the configure stage:
>
> firecontrol:
> checking for a readline compatible library... no

yum install readline-devel

> checking for raw1394_phy_packet_write in -lraw1394... no

yum install libraw1394-devel

I've got firecontrol built just fine here on my F8 laptop. :)

> gscanbus:
> checking for raw1394_new_handle in -lraw1394... no
> configure: error: need libraw1394 from 18.01.2001 or newer

Should also just need libraw1394-devel installed. I know Kristian uses this on 
Fedora w/juju quite often.

> The ieee1394diag package fails configure on the c++ compiler:

Don't know about that one.


-- 
Jarod Wilson
jwilson@redhat.com



