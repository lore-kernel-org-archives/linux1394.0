Subject: Re: Bug in amdtp write_fop.
References: <3DC8D6AF.2000008@t.quake.net>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <3DC8D6AF.2000008@t.quake.net>
Message-ID: <m3vg3awtcy.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 08:34:07 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mike Park <sf415@t.quake.net>
Cc: linux1394-devel@lists.sourceforge.net

Mike Park <sf415@t.quake.net> writes:

> Actually, there is a bug in this code.  The buffer_put_bytes call
> should have count - i and not count as the second parameter.
> 
> Without this fix data can be copied into the buffer multiple times,
> incorrectly.

Yup, that's right, good catch indeed.  I never triggered this bug
though, since I use fwrite() on the fd, and fwrite() uses a buffer
which size is divisible with the amdtp input buffer size (128 bytes).
Changing the amdtp buffer size to eg. 130 bytes triggers the bug, but
it does go away with your patch.  Nice.

Kristian




