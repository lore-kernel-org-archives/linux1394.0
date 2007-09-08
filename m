Message-ID: <46E2D448.3090202@s5r6.in-berlin.de>
Date: Sat, 08 Sep 2007 18:56:40 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394/pcilynx: I2C cleanups
References: <20070908140919.2fdc79e2@hyperion.delvare>
In-Reply-To: <20070908140919.2fdc79e2@hyperion.delvare>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jean Delvare <khali@linux-fr.org>
Cc: linux1394-devel@lists.sourceforge.net, Linux I2C <i2c@lm-sensors.org>, Ben Collins <ben.collins@ubuntu.com>

Jean Delvare wrote:
> * Delete optional and empty i2c client_register and client_unregister
>   callbacks.
> * Use the proper i2c adapter ID.
> * Don't use a template to initialize the i2c_adapter structure, it's
>   inefficient.
> * Update a misleading comment on why we use i2c_transfer rather than
>   higher level i2c functions.

Committed to linux1394-2.6.git. Thanks,
-- 
Stefan Richter
-=====-=-=== =--= -=---
http://arcgraph.de/sr/



