From: randy_dunlap <rdunlap@xenotime.net>
Subject: Re: epoll() example for isoch recv
Message-Id: <20050614220939.4ea5b774.rdunlap@xenotime.net>
In-Reply-To: <dc2f1e9165b5c36fba3583d2aa70c0ca@key.net>
References: <dc2f1e9165b5c36fba3583d2aa70c0ca@key.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 14 22:10:36 2005
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 14 Jun 2005 16:48:50 -0700 Travis Griggs wrote:

| Does anyone have such an example? I have some iso receive code that I 
| need to modify, and I thought I'd give epoll a try. I've had some weird 
| behavior with poll and the 1394 fd's before, which leads to wonder if 
| I'm missing some nuance. So... if you hade to epoll on a 1394 fd, how 
| would you do it? If you have an example using just normal poll() or 
| select(), that actually might be enlightening as well.

Not strictly ieee1394-related, but meybe the epoll web pages
could be helpful to you:

http://www.xmailserver.org/linux-patches/nio-improve.html
http://lse.sourceforge.net/epoll/index.html


| -----------------------------------------
| DISCLAIMER: This email is bound by the terms and conditions described
| at http://www.key.net/disclaimer.htm

barf.

---
~Randy



