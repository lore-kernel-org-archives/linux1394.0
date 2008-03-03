Message-ID: <59ad55d30803030928t47ab84ebs1f37434d6558b72e@mail.gmail.com>
Date: Mon, 3 Mar 2008 12:28:38 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: reread config ROM when device reset the bus
In-Reply-To: <47CC2C95.1050205@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <tkrat.c6610a8633fe0e41@s5r6.in-berlin.de>
	<tkrat.da30e6f15a74e036@s5r6.in-berlin.de>
	<59ad55d30803030817l6fce6716x2a97cc809b15b234@mail.gmail.com>
	<47CC2C95.1050205@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Mon, Mar 3, 2008 at 11:51 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
...
>  Maybe I should rather use fw-device.c::idr_rwsem instead of device.sem,
>  to have better control over who takes the mutex when.  Could also be a
>  new dedicated mutex but we don't want to end up with too many of them...
>  Do you have an opinion?

Using the struct device mutex is fine, and it parallelizes better than
the global idr_mutex (FWIW).  The only concern I have there is that
the device core structs seem to change now and then, and it's not
clear what is implementation details and what is exported for drivers
to use (eg the subsystem sem).

cheers,
Kristian



