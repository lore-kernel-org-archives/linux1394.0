Message-ID: <59ad55d30701252042r28f837dbge6da66366ba16e8d@mail.gmail.com>
Date: Thu, 25 Jan 2007 23:42:27 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: compress gap_count_table
In-Reply-To: <tkrat.83108eddedbc97bd@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.4a00ce60f3601924@s5r6.in-berlin.de>
	<tkrat.83108eddedbc97bd@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 1/25/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Compress the table from 17 int to 16 char.
> Also remove hard-wired references to the array size.

Thanks, added this to the gap count optimization patch.

Kristian



