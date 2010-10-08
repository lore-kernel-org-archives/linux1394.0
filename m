Message-ID: <4CAF7959.70703@s5r6.in-berlin.de>
Date: Fri, 08 Oct 2010 22:04:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 19902] New: /dev/raw1394 stopped working
References: <bug-19902-4803@https.bugzilla.kernel.org/>
	<4CAF0E2B.5000604@s5r6.in-berlin.de>
	<4CAF0E74.7020800@s5r6.in-berlin.de>
In-Reply-To: <4CAF0E74.7020800@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the list:
> https://bugzilla.kernel.org/show_bug.cgi?id=19902
> 
> Werner Lemberg <wl@gnu.org> changed:
> 
>            What    |Removed                     |Added
> ----------------------------------------------------------------------------
>              Status|NEW                         |RESOLVED
>          Resolution|                            |INVALID
> 
> --- Comment #5 from Werner Lemberg <wl@gnu.org>  2010-10-08 17:12:58 ---
> Thanks a lot for your detailed and concise answer!  It was indeed a
> configuration issue: dvgrab as distributed with the current openSuSE factory is
> linked to libraw1394.so.8, which is too old.  Compiling dvgrab manually and
> forcing a link to libraw1394.so.11 makes it work.  I've written a report to the
> opensuse-factory mailing list.

-- 
Stefan Richter
-=====-==-=- =-=- -=---
http://arcgraph.de/sr/



