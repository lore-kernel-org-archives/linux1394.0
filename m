Message-ID: <41473128.4030305@bitplanet.net>
From: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: [PATCH 0/6] Fixes and enhancements to nosy
References: <20040914160900.GM25801@conscoop.ottawa.on.ca>
In-Reply-To: <20040914160900.GM25801@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep 14 11:02:06 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> I have been using nosy a fair bit recently to try and figure out the
> mLAN protocol so I can write a Linux driver.  I fixed it to work with
> 2.6 and have added several features.

Jody, this looks pretty good.  However, I already ported nosy to 2.6, 
it's in the subversion repository on bitplanet.net:

	http://bitplanet.net/svn/nosy/trunk/

I also added kernel level timestamping and rewrote the packet decoding a 
bit.  Could you try to check out the latest version and adjust your 
changes to that code?

Kristian



