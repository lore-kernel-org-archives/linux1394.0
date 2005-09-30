From: Olaf Hering <olh@suse.de>
Subject: Re: oops in sbp2util_find_command_for_SCpnt
Message-ID: <20050930150804.GA21439@suse.de>
References: <20050929200337.GA22184@suse.de> <20050930032420.GH8095@conscoop.ottawa.on.ca> <20050930032948.GJ8095@conscoop.ottawa.on.ca>
Mime-Version: 1.0
In-Reply-To: <20050930032948.GJ8095@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 30 08:09:34 2005
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

 On Thu, Sep 29, Jody McIntyre wrote:

> +++ linux-2.6.14-rc2-git1/drivers/ieee1394/sbp2.c
> @@ -2351,6 +2351,7 @@ static int sbp2_handle_status_write(stru
>  	struct scsi_cmnd *SCpnt = NULL;
>  	u32 scsi_status = SBP2_SCSI_STATUS_GOOD;
>  	struct sbp2_command_info *command;
> +	unsigned int flags;

Thats only half of the truth. Make it a long.

-- 
short story of a lazy sysadmin:
 alias appserv=wotan



