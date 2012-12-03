Date: Mon, 3 Dec 2012 15:06:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH -next] firewire: net: remove unused variable in
	fwnet_receive_broadcast()
Message-ID: <20121203150645.23054225@stein>
In-Reply-To: <CAPgLHd87JfwfhHVyBSSsqCCay8=U5Szv1My-Dvtf93M+AtKAkQ@mail.gmail.com>
References: <CAPgLHd87JfwfhHVyBSSsqCCay8=U5Szv1My-Dvtf93M+AtKAkQ@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Wei Yongjun <weiyj.lk@gmail.com>
Cc: yongjun_wei@trendmicro.com.cn, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Dec 03 Wei Yongjun wrote:
> The variable card is initialized but never used
> otherwise, so remove the unused variable.

Committed to linux1394.git.
-- 
Stefan Richter
-=====-===-- ==-- ---==
http://arcgraph.de/sr/



