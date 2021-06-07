Date: Mon, 7 Jun 2021 17:28:25 +0300
From: Dan Carpenter <dan.carpenter@oracle.com>
Subject: Re: [PATCH] media firewire firedtv-avc fix a buffer overflow in
 avc_ca_pmt()
Message-ID: <20210607142825.GH10983@kadam>
References: <20210607073900.1298-1-yangyanchao6@huawei.com>
MIME-Version: 1.0
In-Reply-To: <20210607073900.1298-1-yangyanchao6@huawei.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yang Yanchao <yangyanchao6@huawei.com>
Cc: linux-distros@vs.openwall.org, linux-media@vger.kernel.org, linux1394-devel@lists.sourceforge.net, mchehab@kernel.org, security@kernel.org

Thanks for resending this patch, but you need to preserve the author
and Reported-by tags.

https://lore.kernel.org/linux-media/YHaulytonFcW+lyZ@mwanda/

You changed the check in fdtv_ca_pmt() but I don't understand why you
did that...  But looking at it again, I think neither of us was correct,
instead of "sizeof(msg->msg) - 4" it should be "- data_pos":

	if (data_length > sizeof(msg->msg) - data_pos)
		return -EINVAL;

I will resend a v2.

regards,
dan carpenter




