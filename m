Message-ID: <22310.64.6.108.100.1102370548.squirrel@www.dennedy.org>
Subject: Re: [libiec61883] amdtp receive using the rawiso API
From: <dan@dennedy.org>
In-Reply-To: <20041205232033.748587fa.hugo@hugovil.com>
References: <20041205232033.748587fa.hugo@hugovil.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 14:03:06 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: hugo@hugovil.com
Cc: linux1394-devel@lists.sourceforge.net

Hugo wrote:
> 	My audio recording device doesn't work anymore when using r35 of
> 	libiec61883, which has been converted to use the rawiso API.
> 	Basically, the problem I'm having is that the AM824 label is 0xFF,
> 	instead of 0x40 (or 0x40 to 0x42). I will investigate more and keep
> 	you informed on that.

OK, please bear in mind that I do not have an audio device against which
to test, so I am relying upon you or Kristian to finalize this. Also, keep
in mind when debugging that a key difference between the old raw1394 iso
receive callback and the new one is that the old supplies the iso header
as part of the data and the new one does not, rather it parses the header
for you and supplies the fields as parameters on the callback. Along the
same lines, the data pointer before was a pointer to quadlet and now it is
pointer to byte. I tried to accomodate these changes, and I will review my
code tonight.





