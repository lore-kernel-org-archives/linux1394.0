MIME-Version: 1.0
Date: Wed, 22 Jan 2014 21:52:51 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: race condition when setting config ROM
In-Reply-To: <cd6cc8c44b85335eb992d95b7f64b480@gatzka.org>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<cd6cc8c44b85335eb992d95b7f64b480@gatzka.org>
Message-ID: <32a143738f93522dc0f6c8206cd8f7ae@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Of course there is a second way to resolve this.

It's just not clearing noByteSwapData in HCControl and operate the OHCI 
completely big endian.

This would have the advantage of simple config ROM updates with quadlet 
_and_ block read request to config ROM supported.

But probably there are other drawbacks if we do so.

Regards,

Stephan




