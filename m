From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Fwd: [Bug 444354] New: segfault in dvgrab [solved]
Date: Tue, 29 Apr 2008 00:57:33 -0400
References: <bug-444354-194327@bugzilla.redhat.com>
	<4814B89D.5070808@s5r6.in-berlin.de>
In-Reply-To: <4814B89D.5070808@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200804290057.33745.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Dan Dennedy <dan@dennedy.org>

On Sunday 27 April 2008 01:32:13 pm Stefan Richter wrote:
> For the list to know:
>
> bugzilla@redhat.com wrote:
> > Please do not reply directly to this email. All additional
> > comments should be made in the comments box of this bug report.
> >
> >
> >
> >
> > https://bugzilla.redhat.com/show_bug.cgi?id=444354
> >
> >            Summary: segfault in dvgrab [solved]
> >            Product: Fedora
> >            Version: rawhide
[...]
> > There is iso_init in libraw1394-juju.patch
> > There is a line:
> >   handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
> > and there is a line:
> >  handle->iso.buffer =
> >    mmap(NULL, buf_packets * max_packet_size,
> >    prot, MAP_SHARED, handle->iso.fd, 0);
> >
> > If we replace max_packet_size with round_to_power_of_two(max_packet_size)
> > in mmap call there is no segfault.
> >
> > Can somebody verify that this is correct?

Mladen was right on the money, and I've patched up the Fedora juju-ized 
libraw1394 1.3.0 builds today, and just forwarded the patch along to the list 
moments ago.


-- 
Jarod Wilson
jwilson@redhat.com



