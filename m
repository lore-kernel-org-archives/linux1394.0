Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <4755C9F7.6090700@s5r6.in-berlin.de>
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<4755C9F7.6090700@s5r6.in-berlin.de>
Date: Thu, 06 Dec 2007 10:31:01 +0900
Message-Id: <1196904661.7108.4.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>


On Tue, 2007-12-04 at 22:43 +0100, Stefan Richter wrote:
> Now I also tested coriander from CVS with libdc1394 from SVN.  The
> camera, an Unibrain Fire-i, is detected and can be controlled on all
> hosts, according to the status LED of the camera.  But
>   - x86-64 + FW323 (OHCI 1.0),
>   - i586 + VT6307 (OHCI 1.1),
>   - i586 + VT6306 (OHCI 1.0),
>   - i586 + NEC (OHCI 1.0)
> don't receive any frames.  No error messages from coriander.
> 
> Only i586 + TSB82AA2 (OHCI 1.1) works.  The display window comes up, and
> I can change sharpness and so on in the live video display.  A minor
> quirk though is that coriander displays a framerate of 0.000 all the time.

The juju code in libdc1394 sets the frame timestamps to zero, hence no
timing information is received when the new stack is used. If juju can
provide timestamps (like video1394 does) then we have to patch
libdc1394.

-- 
Damien 高原 Douxchamps
Assistant Professor, Image Processing Laboratory, NAIST
http://damien.douxchamps.net/





