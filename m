Message-ID: <4CC589DF.9090701@s5r6.in-berlin.de>
Date: Mon, 25 Oct 2010 15:45:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/4] AR fixes
References: <4CC55099.1060602@ladisch.de>
In-Reply-To: <4CC55099.1060602@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Freddie Witherden <freddie@witherden.org>

Clemens Ladisch wrote:
> As it turns out, what breaks asynchronous transfers is the asynchronous
> reception code which writes over everybody else's memory.

Wow, the patch descriptions sound exciting.

The AR buffer management already raised suspicion a long time ago, but I never
found the drive for a serious analysis.
-- 
Stefan Richter
-=====-==-=- =-=- ==--=
http://arcgraph.de/sr/



