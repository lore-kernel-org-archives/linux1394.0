Subject: Re: Fun with libdc1394-0.9.1
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <3FB93D2B.2060705@irl.cri.nz>
References: <3FB45BCF.1020902@irl.cri.nz> <1069059854.400.46.camel@spiff> 
	<3FB93D2B.2060705@irl.cri.nz>
Message-Id: <1069237612.483.23.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 19 02:28:02 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johann Schoonees <j.schoonees@irl.cri.nz>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Hi Johann,

On Mon, 2003-11-17 at 22:27, Johann Schoonees wrote:

> I am currently using a messy replacement for=20
> dc1394_dma_multi_capture() which I'll share with you for what it's=20
> worth.  It fixes most of the issues above but I don't much like it -=20
> the developers will be able to offer a much better solution by=20
> expanding the dc1394_cameracapture structure and adding a dedicated=20
> new function for polling.

Your additions/changes look very interesting. I suggest you make the
definitive changes you wish (add. function, struct additions,...) to
libdc and submit a patch. You can even add a demo program in examples/
to demonstrate how to use the new features/functions.

I can't help you much with this part of libdc but I can test your code
and add it to libdc... if it works fine of course! ;-)

Damien=20

PS: there is a specific mailing list for libdc1394.

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




