Subject: Re: iSight
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <sa7fzjycuka.wl%t@keshi.org>
References: <sa7k79ccg6p.wl%t@keshi.org>  <sa7fzjycuka.wl%t@keshi.org>
Message-Id: <1061279199.477.6.camel@hobbes>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 02:18:01 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YAEGASHI Takeshi <t@keshi.org>
Cc: linux1394-devel@lists.sourceforge.net

Takeshi-san,

On Tue, 2003-08-19 at 03:20, YAEGASHI Takeshi wrote:

> 00000414 00095218 Root directory
> 00000418 03080007 Vendor id: 0x080007
> 0000041c 81000026 Descriptor leaf: 0x4b4
> 00000420 0c0083c0 Node capabilities: 0x83c0
> 00000424 17000008 Model id: 8
> 00000428 8100002b Descriptor leaf: 0x4d4
> 0000042c d1000004 Unit directory: 0x43c
> 00000430 d100000b Unit directory: 0x45c
> 00000434 d1000010 Unit directory: 0x474
> 00000438 d1000019 Unit directory: 0x49c

Several unit directories is not yet supported by libdc. I did not know
such things exist. At least one of the extra unit_directory refers to
the audio capabilities of the camera.

> 0000043c 0003937d Unit directory
> 00000440 1200a02d Unit spec id: 0xa02d
> 00000444 13000102 Unit sw version: 0x0102
> 00000448 d4000001 Logical unit directory: 0x44c

> I found libdc1394 hard-coded some addresses and offsets around, which
> wasn't suitable for iSight's config rom layout.  I've just arranged
> them and run an example and got following result:

You can try the libdc CVS: the hardcoded offset have been removed
recently.=20

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




