Message-ID: <53131E8C.5000300@hurleysoftware.com>
Date: Sun, 02 Mar 2014 07:05:32 -0500
From: Peter Hurley <peter@hurleysoftware.com>
MIME-Version: 1.0
Subject: Re: [PATCH v2 1/3] firewire: ohci: Refactor software reset
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-1-git-send-email-peter@hurleysoftware.com>	<1393340264-5537-2-git-send-email-peter@hurleysoftware.com>
	<20140302130147.22503a34@stein>
In-Reply-To: <20140302130147.22503a34@stein>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

On 03/02/2014 07:01 AM, Stefan Richter wrote:
> On Feb 25 Peter Hurley wrote:
>> +	for (i = 0; i < 500; i--) {
>
> This is a baroque way to write
>
> 	for (i = 0; i < 2147483647; i++) {

Rebase error. The original monolithic version was a countdown from 100.

I'll redo this series with the revert first and this fix included.

Regards,
Peter Hurley



