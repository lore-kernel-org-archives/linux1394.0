Date: Sat, 17 Apr 2010 10:52:35 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH libraw1394] Fix for overlooked device HUP with 'firewire'
	stack
In-Reply-To: <1271441740-16651-1-git-send-email-phurley@charter.net>
Message-ID: <tkrat.f29b687f7549cd10@s5r6.in-berlin.de>
References: <1271441740-16651-1-git-send-email-phurley@charter.net>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>, Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On 16 Apr, Peter Hurley wrote:
> Please consider applying this patch as this problem has been rediscovered
> several times.

Thanks Peter.  Dan, you can pick it up from the mirror repo at
kernel.org, "testing" branch.
    git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing

(Note to myself:  AFAIR we still have to fix another node removal
related issue --- updating of the default ioctl fd and the isochronous
fd if any of them became invalid.)
-- 
Stefan Richter
-=====-==-=- -=-- =---=
http://arcgraph.de/sr/




