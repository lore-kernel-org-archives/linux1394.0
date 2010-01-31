MIME-Version: 1.0
Sender: ddennedy@gmail.com
In-Reply-To: <20100131015418.GA8312@gallifrey>
References: <20100131015418.GA8312@gallifrey>
Date: Sat, 30 Jan 2010 18:26:17 -0800
Message-ID: <27dd34e61001301826p460d921aid20842cb1f917505@mail.gmail.com>
Subject: Re: libraw1394 return values
From: Dan Dennedy <dan@dennedy.org>
Content-Type: multipart/alternative; boundary=000feaf9698af7959e047e6c97cf
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Dr. David Alan Gilbert" <dave@treblig.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

--000feaf9698af7959e047e6c97cf
Content-Type: text/plain; charset=ISO-8859-1

As of beginning of 2010 I am no longer maintaining ieee1394 backend. So its
fine with firewire.

On Jan 30, 2010 5:59 PM, "Dr. David Alan Gilbert" <dave@treblig.org> wrote:

Hi Dan,
 I just filed this bug in the ubuntu bug repo on libraw1394
but then thought it worth tracking it back to the maintainer:

https://bugs.launchpad.net/ubuntu/+source/libraw1394/+bug/514965

In /usr/include/libraw1394/raw1394.h and /usr/share/doc/libraw1394-doc
the raw1394_start_read function is defined to:

'Returns: 0 on success or -1 on failure (sets errno)'

however, this doesn't seem to be the whole story.

It looks like if you are using the raw1394 module and it's opening
that device then internally it uses a ieee1394_start_read function that
returns the size of the write done on the device, not a 0/-1 return.

If you use the firewire_core set of kernel modules then the library uses
fw_start_read that via a send_request function calls an ioctl that looks
like it does return a 0/-1 as defined.

An added worry is that ieee1394_start_read returns the size of the write,
that in itself is the size of raw1394_request whose size varies between
32 and 64bit hosts (5 32bit values, 4 64bit values - I think it's getting
an alignment after the 32bits on a 64bit host); so actually the 'correct'
return value varies between platforms. (although the variation in size
is apparently correct looking at the kernel code - which has a gross
hack to figure out which it should do).

Dave

--
 -----Open up your eyes, open up your mind, open up your code -------
/ Dr. David Alan Gilbert    | Running GNU/Linux on Alpha,68K| Happy  \
\ gro.gilbert @ treblig.org | MIPS,x86,ARM,SPARC,PPC & HPPA | In Hex /
 \ _________________________|_____ http://www.treblig.org   |_______/

--000feaf9698af7959e047e6c97cf
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"

<p>As of beginning of 2010 I am no longer maintaining ieee1394 backend. So =
its fine with firewire.</p>
<p><blockquote type=3D"cite">On Jan 30, 2010 5:59 PM, &quot;Dr. David Alan =
Gilbert&quot; &lt;<a href=3D"mailto:dave@treblig.org">dave@treblig.org</a>&gt=
; wrote:<br><br>Hi Dan,<br>
 =A0I just filed this bug in the ubuntu bug repo on libraw1394<br>
but then thought it worth tracking it back to the maintainer:<br>
<br>
<a href=3D"https://bugs.launchpad.net/ubuntu/+source/libraw1394/+bug/514965=
" target=3D"_blank">https://bugs.launchpad.net/ubuntu/+source/libraw1394/+b=
ug/514965</a><br>
<br>
In /usr/include/libraw1394/raw1394.h and /usr/share/doc/libraw1394-doc<br>
the raw1394_start_read function is defined to:<br>
<br>
&#39;Returns: 0 on success or -1 on failure (sets errno)&#39;<br>
<br>
however, this doesn&#39;t seem to be the whole story.<br>
<br>
It looks like if you are using the raw1394 module and it&#39;s opening<br>
that device then internally it uses a ieee1394_start_read function that<br>
returns the size of the write done on the device, not a 0/-1 return.<br>
<br>
If you use the firewire_core set of kernel modules then the library uses<br>
fw_start_read that via a send_request function calls an ioctl that looks<br>
like it does return a 0/-1 as defined.<br>
<br>
An added worry is that ieee1394_start_read returns the size of the write,<b=
r>
that in itself is the size of raw1394_request whose size varies between<br>
32 and 64bit hosts (5 32bit values, 4 64bit values - I think it&#39;s getti=
ng<br>
an alignment after the 32bits on a 64bit host); so actually the &#39;correc=
t&#39;<br>
return value varies between platforms. (although the variation in size<br>
is apparently correct looking at the kernel code - which has a gross<br>
hack to figure out which it should do).<br>
<br>
Dave<br>
<font color=3D"#888888"><br>
--<br>
=A0-----Open up your eyes, open up your mind, open up your code -------<br>
/ Dr. David Alan Gilbert =A0 =A0| Running GNU/Linux on Alpha,68K| Happy =A0=
\<br>
\ gro.gilbert @ <a href=3D"http://treblig.org" target=3D"_blank">treblig.or=
g</a> | MIPS,x86,ARM,SPARC,PPC &amp; HPPA | In Hex /<br>
=A0\ _________________________|_____ <a href=3D"http://www.treblig.org" tar=
get=3D"_blank">http://www.treblig.org</a> =A0 |_______/<br>
</font></blockquote></p>

--000feaf9698af7959e047e6c97cf--



