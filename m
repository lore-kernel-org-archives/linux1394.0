Date: Sun, 20 Mar 2016 17:20:01 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/2] testlibraw: build the CLOCK_MONOTONIC_RAW test
	conditionally
Message-ID: <20160320172001.7a2f8e63@kant>
In-Reply-To: <1455268688-12352-2-git-send-email-thomas.petazzoni@free-electrons.com>
References: <1455268688-12352-1-git-send-email-thomas.petazzoni@free-electrons.com>
	<1455268688-12352-2-git-send-email-thomas.petazzoni@free-electrons.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Thomas Petazzoni <thomas.petazzoni@free-electrons.com>
Cc: linux1394-devel@lists.sourceforge.net

On Feb 12 Thomas Petazzoni wrote:
> CLOCK_MONOTONIC_RAW is a somewhat recent addition, and some older
> toolchains/kernels may not have the support for it. Therefore, we
> build the part of the test that uses CLOCK_MONOTONIC_RAW only when
> this definition is available.
[...]

This too was committed to libraw1394.git now and will probably be released
in v2.1.2 next weekend.
-- 
Stefan Richter
-======----- --== =-=--
http://arcgraph.de/sr/



