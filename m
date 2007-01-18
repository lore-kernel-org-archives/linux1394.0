Message-ID: <45AF3D3B.6070208@s5r6.in-berlin.de>
Date: Thu, 18 Jan 2007 10:26:19 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Bug report for libiec61883 (MacPro)
References: <26d2cb010701172035p170475bdube47f54c12268f75@mail.gmail.com>
In-Reply-To: <26d2cb010701172035p170475bdube47f54c12268f75@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: leon zadorin <leonleon77@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net, bcollins@debian.org

leon zadorin wrote:
> On MacPro, kernel 2.6.18 (replicated also on kernel 2.6.19.2) and
> libiec61883 (latest dowload from
> http://www.linux1394.org/dl/libiec61883-1.1.0.tar.gz):
> running "test-dv" and or "test-mpeg2" (from examples subdir) freezes
> the whole machine.

We need a log of the kernel panic. Switch away from X11 to a text
console and start the test cases. With a bit of luck, enough kernel
messages make it to the console. Write them down or take a photograph.
(Don't send photos to the list; you can create a bug entry at
bugzilla.kernel.org and attach the photo there.)
-- 
Stefan Richter
-=====-=-=== ---= =--=-
http://arcgraph.de/sr/



