Subject: Re: Linux as a SBP-2 device
From: Justin Cormack <justin@street-vision.com>
In-Reply-To: <Pine.LNX.4.53.0306240947200.9873@blake.timetraveller.org>
References: <m19Ulzk-000TqqC@cloud.wampner.org> 
	<Pine.LNX.4.53.0306240947200.9873@blake.timetraveller.org>
Message-Id: <1056472947.17746.2.camel@lotte>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 24 09:44:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Robert Brockway <robert@timetraveller.org>
Cc: eww@wampner.org, 1394 <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-06-24 at 14:50, Robert Brockway wrote:
> On Tue, 24 Jun 2003 eww@wampner.org wrote:
> 
> > Hi, I joined this list after seeing a message from a person named Manish
> > saying that he was about to post some code to do SPB-2 device emulation
> > using Linux (i.e. make Linux look like a FW HD to another computer).
> 
> Given than sbp2 devices themselves emulate a SCSI disk, this would seem to
> be a lot of emulation going on :)  Surely it would make more sense to use
> or improve Linux's Network Block Device code than to tie anything to sbp2
> specifically.

Emulating scsi is really simple (modulo dealing with errors). Most
"native" sbp2 devices are ide and do it anyway. nbd is completely non
standard (and exists in a huge variety of incompatible versions) and is
not supported on non Linux hosts. ANd CPUs are fast...

Justin





